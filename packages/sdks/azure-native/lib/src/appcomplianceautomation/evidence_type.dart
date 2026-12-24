import 'package:pulumi/pulumi.dart' as pulumi;

/// Evidence type.
enum EvidenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  file("File"),
  autoCollectedEvidence("AutoCollectedEvidence"),
  data("Data");

  static EvidenceType fromValue(String value) => switch (value) {
    "File" => .file,
    "AutoCollectedEvidence" => .autoCollectedEvidence,
    "Data" => .data,
    _ => throw ArgumentError('Unknown EvidenceType value: $value'),
  };
}
