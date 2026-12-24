import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode of Authentication.
enum KafkaAuthMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  systemAssignedManagedIdentity("SystemAssignedManagedIdentity"),
  userAssignedManagedIdentity("UserAssignedManagedIdentity"),
  sasl("Sasl"),
  x509Certificate("X509Certificate"),
  anonymous("Anonymous");

  static KafkaAuthMethod fromValue(String value) => switch (value) {
    "SystemAssignedManagedIdentity" => .systemAssignedManagedIdentity,
    "UserAssignedManagedIdentity" => .userAssignedManagedIdentity,
    "Sasl" => .sasl,
    "X509Certificate" => .x509Certificate,
    "Anonymous" => .anonymous,
    _ => throw ArgumentError('Unknown KafkaAuthMethod value: $value'),
  };
}
