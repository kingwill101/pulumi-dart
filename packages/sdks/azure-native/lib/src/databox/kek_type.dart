import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of encryption key used for key encryption.
enum KekType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoftManaged("MicrosoftManaged"),
  valueCustomerManaged("CustomerManaged");

  static KekType fromValue(String value) => switch (value) {
    "MicrosoftManaged" => .valueMicrosoftManaged,
    "CustomerManaged" => .valueCustomerManaged,
    _ => throw ArgumentError('Unknown KekType value: $value'),
  };
}
