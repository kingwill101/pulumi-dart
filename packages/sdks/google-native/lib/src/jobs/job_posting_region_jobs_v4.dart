import 'package:pulumi/pulumi.dart' as pulumi;

/// The job PostingRegion (for example, state, country) throughout which the job is available. If this field is set, a LocationFilter in a search query within the job region finds this job posting if an exact location match isn't specified. If this field is set to PostingRegion.NATION or PostingRegion.ADMINISTRATIVE_AREA, setting job Job.addresses to the same location level as this field is strongly recommended.
enum JobPostingRegionJobsV4(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  postingRegionUnspecified("POSTING_REGION_UNSPECIFIED"),
  administrativeArea("ADMINISTRATIVE_AREA"),
  nation("NATION"),
  telecommute("TELECOMMUTE");

  static JobPostingRegionJobsV4 fromValue(String value) => switch (value) {
    "POSTING_REGION_UNSPECIFIED" => .postingRegionUnspecified,
    "ADMINISTRATIVE_AREA" => .administrativeArea,
    "NATION" => .nation,
    "TELECOMMUTE" => .telecommute,
    _ => throw ArgumentError('Unknown JobPostingRegionJobsV4 value: $value'),
  };
}
