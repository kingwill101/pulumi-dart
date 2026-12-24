import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The state of DS records for this domain. Used to enable or disable automatic DNSSEC.
enum GoogleDomainsDnsDsState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dsStateUnspecified("DS_STATE_UNSPECIFIED"),
  dsRecordsUnpublished("DS_RECORDS_UNPUBLISHED"),
  dsRecordsPublished("DS_RECORDS_PUBLISHED");

  static GoogleDomainsDnsDsState fromValue(String value) => switch (value) {
    "DS_STATE_UNSPECIFIED" => .dsStateUnspecified,
    "DS_RECORDS_UNPUBLISHED" => .dsRecordsUnpublished,
    "DS_RECORDS_PUBLISHED" => .dsRecordsPublished,
    _ => throw ArgumentError('Unknown GoogleDomainsDnsDsState value: $value'),
  };
}
