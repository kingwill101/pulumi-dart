import 'package:pulumi/pulumi.dart' as pulumi;

/// Emission format type.
enum EmissionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  iPFIX("IPFIX");

  static EmissionType fromValue(String value) => switch (value) {
    "IPFIX" => .iPFIX,
    _ => throw ArgumentError('Unknown EmissionType value: $value'),
  };
}
