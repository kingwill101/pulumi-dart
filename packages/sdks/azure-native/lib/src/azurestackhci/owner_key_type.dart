import 'package:pulumi/pulumi.dart' as pulumi;

/// Owner key type
enum OwnerKeyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  microsoftManaged("MicrosoftManaged");

  static OwnerKeyType fromValue(String value) => switch (value) {
    "MicrosoftManaged" => .microsoftManaged,
    _ => throw ArgumentError('Unknown OwnerKeyType value: $value'),
  };
}
