import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication method.
enum RegistryEndpointAuthenticationMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  systemAssignedManagedIdentity("SystemAssignedManagedIdentity"),
  userAssignedManagedIdentity("UserAssignedManagedIdentity"),
  anonymous("Anonymous"),
  artifactPullSecret("ArtifactPullSecret");

  static RegistryEndpointAuthenticationMethod fromValue(String value) =>
      switch (value) {
        "SystemAssignedManagedIdentity" => .systemAssignedManagedIdentity,
        "UserAssignedManagedIdentity" => .userAssignedManagedIdentity,
        "Anonymous" => .anonymous,
        "ArtifactPullSecret" => .artifactPullSecret,
        _ => throw ArgumentError(
          'Unknown RegistryEndpointAuthenticationMethod value: $value',
        ),
      };
}
