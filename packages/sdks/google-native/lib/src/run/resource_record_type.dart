import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource record type. Example: `AAAA`.
enum ResourceRecordType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  recordTypeUnspecified("RECORD_TYPE_UNSPECIFIED"),
  a("A"),
  aaaa("AAAA"),
  cname("CNAME");

  static ResourceRecordType fromValue(String value) => switch (value) {
    "RECORD_TYPE_UNSPECIFIED" => .recordTypeUnspecified,
    "A" => .a,
    "AAAA" => .aaaa,
    "CNAME" => .cname,
    _ => throw ArgumentError('Unknown ResourceRecordType value: $value'),
  };
}
