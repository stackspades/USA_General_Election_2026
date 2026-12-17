using Newtonsoft.Json.Linq;

namespace ElectionArchiver;

internal class DataProcessor
{
    private readonly AssociatedPressApi _api;

    internal DataProcessor()
    {
        _api = new AssociatedPressApi();
    }
    internal DataProcessor(AssociatedPressApi api)
    {
        _api = api;
    }

    private JObject ProcessMetadata()
    {
        var metadata = _api.GetData(_api.GetMetadataLink());
        var metadataDictionary = metadata.ToObject<Dictionary<string, Metadata>>();
        InfoErrorLogger.LogAndPrintInfo("");
        return metadata;
    }

    private void ProcessCandidates(JObject metadata)
    {
        var candidates = metadata.ToObject<List<Candidate>>();
        InfoErrorLogger.LogAndPrintInfo("");
    }
    
    private void ProcessIncumbents(JObject metadata)
    {
        var candidates = metadata.ToObject<List<Incumbent>>();
        InfoErrorLogger.LogAndPrintInfo("");
    }

    public void Run()
    {
        var metadata = ProcessMetadata();
        ProcessCandidates(metadata);
        ProcessIncumbents(metadata);
    }
}

