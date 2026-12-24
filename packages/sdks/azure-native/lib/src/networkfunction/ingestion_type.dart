import 'package:pulumi/pulumi.dart' as pulumi;

/// The ingestion type.
enum IngestionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  iPFIX("IPFIX");

  static IngestionType fromValue(String value) => switch (value) {
    "IPFIX" => .iPFIX,
    _ => throw ArgumentError('Unknown IngestionType value: $value'),
  };
}
