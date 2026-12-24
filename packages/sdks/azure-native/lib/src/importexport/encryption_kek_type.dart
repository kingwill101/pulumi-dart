import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of kek encryption key
enum EncryptionKekType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoftManaged("MicrosoftManaged"),
  valueCustomerManaged("CustomerManaged");

  static EncryptionKekType fromValue(String value) => switch (value) {
    "MicrosoftManaged" => .valueMicrosoftManaged,
    "CustomerManaged" => .valueCustomerManaged,
    _ => throw ArgumentError('Unknown EncryptionKekType value: $value'),
  };
}
