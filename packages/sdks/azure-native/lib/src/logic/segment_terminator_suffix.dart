import 'package:pulumi/pulumi.dart' as pulumi;

/// The segment terminator suffix.
enum SegmentTerminatorSuffix(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueNone("None"),
  valueCR("CR"),
  valueLF("LF"),
  valueCRLF("CRLF");

  static SegmentTerminatorSuffix fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "None" => .valueNone,
    "CR" => .valueCR,
    "LF" => .valueLF,
    "CRLF" => .valueCRLF,
    _ => throw ArgumentError('Unknown SegmentTerminatorSuffix value: $value'),
  };
}
