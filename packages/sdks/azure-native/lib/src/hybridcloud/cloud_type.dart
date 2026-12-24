import 'package:pulumi/pulumi.dart' as pulumi;

/// The cloud connector type.
enum CloudType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAWS("AWS");

  static CloudType fromValue(String value) => switch (value) {
    "AWS" => .valueAWS,
    _ => throw ArgumentError('Unknown CloudType value: $value'),
  };
}
