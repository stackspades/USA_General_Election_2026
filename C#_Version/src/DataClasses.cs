using System.Text.Json.Serialization;

namespace ElectionArchiver;

public class Metadata
{
    [JsonPropertyName("eventID")]
    public string? EventId { get; set; }

    [JsonPropertyName("raceType")]
    public string? RaceType { get; set; }

    [JsonPropertyName("raceTypeID")]
    public string? RaceTypeId { get; set; }

    [JsonPropertyName("tabulationStatus")]
    public string? TabulationStatus { get; set; }

    [JsonPropertyName("raceCallStatus")]
    public string? RaceCallStatus { get; set; }

    [JsonPropertyName("officeID")]
    public string? OfficeId { get; set; }

    [JsonPropertyName("officeName")]
    public string? OfficeName { get; set; }

    [JsonPropertyName("currentParty")]
    public string? CurrentParty { get; set; }

    [JsonPropertyName("currentPartyCaucus")]
    public string? CurrentPartyCaucus { get; set; }

    [JsonPropertyName("eevpEdayInPerson")]
    public double? EevpEDayInPerson { get; set; }

    [JsonPropertyName("eevpAdvanceTotal")]
    public double? EevpAdvanceTotal { get; set; }

    [JsonPropertyName("eevpAbsenteeMail")]
    public double? EevpAbsenteeMail { get; set; }

    [JsonPropertyName("eevpProvisional")]
    public double? EevpProvisional { get; set; }

    [JsonPropertyName("eevpAdvanceInPerson")]
    public double? EevpAdvanceInPerson { get; set; }

    [JsonPropertyName("winThreshold")]
    public double? WinThreshold { get; set; }

    [JsonPropertyName("national")]
    public bool? National { get; set; }

    [JsonPropertyName("rankedChoice")]
    public bool? RankedChoice { get; set; }

    [JsonPropertyName("state")]
    public bool? State { get; set; }

    [JsonPropertyName("keyRace")]
    public bool? KeyRace { get; set; }

    [JsonPropertyName("raceID")]
    public string? RaceId { get; set; }

    [JsonPropertyName("seatNum")]
    public string? SeatNum { get; set; }

    [JsonPropertyName("electionDate")]
    public string? ElectionDate { get; set; }

    [JsonPropertyName("statePostal")]
    public string? StatePostal { get; set; }

    [JsonPropertyName("isCertified")]
    public bool? IsCertified { get; set; }

    [JsonPropertyName("firstPollClosingTime")]
    public string? FirstPollClosingTime { get; set; }

    [JsonPropertyName("censusDistrict")]
    public string? CensusDistrict { get; set; }

    [JsonPropertyName("seatName")]
    public string? SeatName { get; set; }

    [JsonPropertyName("incumbentID")]
    public string? IncumbentId { get; set; }

    [JsonPropertyName("suppOfficeID")]
    public string? SuppOfficeId { get; set; }

    [JsonPropertyName("description")]
    public string? Description { get; set; }

    [JsonPropertyName("category")]
    public string? Category { get; set; }

    [JsonPropertyName("summary")]
    public string? Summary { get; set; }

    [JsonPropertyName("designation")]
    public string? Designation { get; set; }

    [JsonPropertyName("partyRaceCall")]
    public string? PartyRaceCall { get; set; }

    [JsonPropertyName("uncontested")]
    public bool? Uncontested { get; set; }

    [JsonPropertyName("numRunoff")]
    public int? NumRunoff { get; set; }

    [JsonPropertyName("tabulationStatusPhase")]
    public string? TabulationStatusPhase { get; set; }

    [JsonPropertyName("position")]
    public string? Position { get; set; }
}

public class Candidate
{
    [JsonPropertyName("first")]
    public string? First { get; set; }

    [JsonPropertyName("middle")]
    public string? Middle { get; set; }

    [JsonPropertyName("last")]
    public string? Last { get; set; }

    [JsonPropertyName("party")]
    public string? Party { get; set; }

    [JsonPropertyName("candidateID")]
    public string? CandidateId { get; set; }

    [JsonPropertyName("ballotOrder")]
    public int? BallotOrder { get; set; }

    [JsonPropertyName("editorialCandidate")]
    public bool? EditorialCandidate { get; set; }

    [JsonPropertyName("advanceInPerson")]
    public int? AdvanceInPerson { get; set; }

    [JsonPropertyName("typeTotal")]
    public int? TypeTotal { get; set; }

    [JsonPropertyName("hasPhoto")]
    public bool? HasPhoto { get; set; }

    [JsonPropertyName("suffix")]
    public string? Suffix { get; set; }

    [JsonPropertyName("incumbent")]
    public bool? Incumbent { get; set; }

    [JsonPropertyName("nickname")]
    public string? Nickname { get; set; }

    [JsonPropertyName("caucusWith")]
    public string? CaucusWith { get; set; }

    [JsonPropertyName("abbrv")]
    public string? Abbrv { get; set; }
}

public class Incumbent
{
    [JsonPropertyName("first")]
    public string? First { get; set; }

    [JsonPropertyName("last")]
    public string? Last { get; set; }

    [JsonPropertyName("party")]
    public string? Party { get; set; }

    [JsonPropertyName("candidateID")]
    public string? CandidateId { get; set; }

    [JsonPropertyName("polID")]
    public string? PolId { get; set; }

    [JsonPropertyName("polNum")]
    public string? PolNum { get; set; }

    [JsonPropertyName("nickname")]
    public string? Nickname { get; set; }

    [JsonPropertyName("caucusWith")]
    public string? CaucusWith { get; set; }

    [JsonPropertyName("abbrv")]
    public string? Abbrv { get; set; }
}