import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode of Authentication.
enum MqttAuthMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  systemAssignedManagedIdentity("SystemAssignedManagedIdentity"),
  userAssignedManagedIdentity("UserAssignedManagedIdentity"),
  serviceAccountToken("ServiceAccountToken"),
  x509Certificate("X509Certificate"),
  anonymous("Anonymous");

  static MqttAuthMethod fromValue(String value) => switch (value) {
    "SystemAssignedManagedIdentity" => .systemAssignedManagedIdentity,
    "UserAssignedManagedIdentity" => .userAssignedManagedIdentity,
    "ServiceAccountToken" => .serviceAccountToken,
    "X509Certificate" => .x509Certificate,
    "Anonymous" => .anonymous,
    _ => throw ArgumentError('Unknown MqttAuthMethod value: $value'),
  };
}
