using System.Configuration;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using System.Net;

namespace ElectionArchiver;
using System.Text.RegularExpressions;
internal class AssociatedPressApi
{
    private readonly DateTime _electionDate;
    private readonly string _metadataLink;
    private readonly string _progressLink;
    private string _detailLink;
    private readonly HttpClient _client;
    private static readonly HttpClientHandler Handler = new HttpClientHandler
    {
        AutomaticDecompression =
            DecompressionMethods.GZip |
            DecompressionMethods.Deflate |
            DecompressionMethods.Brotli
    };
    
    internal AssociatedPressApi()
    {
        _electionDate = GetElectionDate();
        _metadataLink = GetFinalLink(ConfigurationManager.AppSettings["MetadataLink"] ?? string.Empty);
        _progressLink = GetFinalLink(ConfigurationManager.AppSettings["ProgressLink"] ?? string.Empty);
        _detailLink = string.Empty;
        _client = new HttpClient(Handler);
        _client.DefaultRequestHeaders.Clear();
        _client.DefaultRequestHeaders.UserAgent.ParseAdd(
            "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/120.0.0.0 Safari/537.36"
        );
        _client.DefaultRequestHeaders.Accept.ParseAdd("application/json");
    }

    private static DateTime GetElectionDate()
    {
        string electionDateConfiguration = ConfigurationManager.AppSettings["ElectionDate"] ?? string.Empty;
        if (string.IsNullOrEmpty(electionDateConfiguration))
        {
            throw new ArgumentNullException(nameof(electionDateConfiguration),"App.config setting ElectionDate must be filled in with a valid date in YYYY-mm-dd format.");
        }
        if(DateTime.TryParse(s: electionDateConfiguration, out DateTime electionDateFound))
        {
            return electionDateFound.Date;
        }
        throw new InvalidCastException($"Unable to cast App.config setting ElectionDate to DateTime. Value passed in was \"{electionDateConfiguration}\".");
    }

    /// <summary>
    /// Helper function to convert the univeral base link of the Associated Press's data links
    /// into the specific links that will be used to get actual election data from the
    /// election date being requested. Metadata links and progress links are almost identical
    /// because metadata and progress data is stored at the national level as one large JSON
    /// file. Detail links and files are a race by race case, so statePostal and raceId are
    /// only used when requesting the county level detailed data of a single race from the
    /// Associated Press. 
    /// </summary>
    /// <param name="baseLink"></param>
    /// <param name="statePostal"></param>
    /// <param name="raceId"></param>
    /// <returns></returns>
    /// <exception cref="ArgumentNullException"></exception>
    /// <exception cref="ArgumentException"></exception>
    /// <exception cref="InvalidDataException"></exception>
    private string GetFinalLink(
        string baseLink, 
        string? statePostal=null, 
        string? raceId=null
    )
    {
        if (string.IsNullOrEmpty(baseLink))
        {
            throw new ArgumentNullException(nameof(baseLink), "baseLink must not be empty. Check App.config for missing app settings.");
        }

        if (!baseLink.StartsWith("https"))
        {
            throw new ArgumentException($"baseLink must be an https link. Link that was passed in was \"{baseLink}\"");
        }
        string linkWithSubstitutedDate = baseLink.Replace("****-**-**", _electionDate.ToString("yyyy-MM-dd"));
        if (
            linkWithSubstitutedDate.Contains("/**/***********/") && 
            statePostal != null && 
            raceId != null &&
            Regex.Match(statePostal,"^[A-Z]{2}$").Success &&
            Regex.Match(raceId, "^[0-9]{8}[A-Z]{2}[0-9]+?$").Success
            )
        {
            string finalDetailLink = linkWithSubstitutedDate.Replace(
                "/**/***********/", 
                $"/{statePostal}/{raceId}");
        }
        else if (
            linkWithSubstitutedDate.Contains("/**/***********/") &&
            (statePostal == null ||
            raceId == null ||
            !Regex.Match(statePostal ?? string.Empty, "^[A-Z]{2}$").Success ||
            !Regex.Match(raceId, "^[0-9]{8}[A-Z]{2}[0-9]+?$").Success)
        )
        {
            throw new InvalidDataException(
                $@"Link being requested is for details of a race, but the link is missing 
sufficient information regarding the state's postal code or the race's unique ID. A valid 
state postal code is TX for Texas. Must always be exactly 2 uppercase letters with no white
space anywhere. A valid race ID is 20261107TX0. This is assembled by putting the date of
the election in YYYYmmdd format immediately followed by the state's postal code followed
by a some string of one or more digits with no white space anywhere in the ID. 
The postal code that was passed was {statePostal ?? "NULL"} and the race ID that was
passed in was {raceId ?? "NULL"}.");
        }
        return linkWithSubstitutedDate;
    }

    internal JObject GetData(string link)
    {
        try
        {
            using var response = _client.GetAsync(link).GetAwaiter().GetResult();
            //response.EnsureSuccessStatusCode();

            var jsonResponse = response.Content.ReadAsStringAsync().GetAwaiter().GetResult();
            var contentType = response.Content.Headers.ContentType?.ToString();
            var encoding = response.Content.Headers.ContentEncoding;
            //Console.WriteLine(jsonResponse);
            Console.WriteLine($"Status: {response.StatusCode}");
            Console.WriteLine($"Content-Type: {contentType}");
            Console.WriteLine($"Content-Encoding: {string.Join(",", encoding)}");
            if (!response.IsSuccessStatusCode)
            {
                throw new Exception(
                    $"HTTP {(int)response.StatusCode} - {response.ReasonPhrase}\n{jsonResponse}"
                );
            }
            JObject metadata = JObject.Parse(jsonResponse);
            return metadata;
        }
        catch (TaskCanceledException ex)
        {
            InfoErrorLogger.LogAndPrintError(
                $@"Function GetData in /src/AssociatedPressApi.cs around line 107 threw 
a TaskCanceledException when attempting to get an asynchronous response from {link}. 
The request failed due to a time out and a response took too long to complete.
Here is the official error: {ex}");
            return new JObject();
        }
        catch (InvalidOperationException ex)
        {
            InfoErrorLogger.LogAndPrintError(
                $@"Function GetData in /src/AssociatedPressApi.cs around line 107 threw 
an InvalidOperationException when attempting to get an asynchronous response from {link}. 
Here is the official error: {ex}");
            return new JObject();
        }
        catch (HttpRequestException ex)
        {
            InfoErrorLogger.LogAndPrintError(
                $@"Function GetData in /src/AssociatedPressApi.cs around line 107 threw 
an HttpRequestException when attempting a GET request to {link}. Either the 
ensure success status code failed, or calling to get async response failed. Here is the 
official error: {ex}");
            return new JObject();
        }
        catch (JsonReaderException ex)
        {
            InfoErrorLogger.LogAndPrintError(
                $@"Function GetData in /src/AssociatedPressApi.cs around line 111 threw 
a JsonReaderException when attempting to parse the JSON response from {link}. Here is the 
official error: {ex}");
            return new JObject();
        }
        catch (Exception ex)
        {
            InfoErrorLogger.LogAndPrintError(
                $@"Function GetData in /src/AssociatedPressApi.cs around line 103 threw 
an Exception when attempting to make API call to {link}. Here is the 
official error: {ex}");
            return new JObject();
        }
    }

    internal string GetMetadataLink()
    {
        return _metadataLink;
    }

    internal string GetProgressLink()
    {
        return _progressLink;
    }

    internal string GetDetailLink()
    {
        return _detailLink;
    }

    internal void SetDetailLink(string detailLink)
    {
        _detailLink = detailLink;
    }
}