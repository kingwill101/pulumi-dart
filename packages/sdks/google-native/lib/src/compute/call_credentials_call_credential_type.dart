import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of call credentials to use for GRPC requests to the SDS server. This field can be set to one of the following: - GCE_VM: The local GCE VM service account credentials are used to access the SDS server. - FROM_PLUGIN: Custom authenticator credentials are used to access the SDS server.
enum CallCredentialsCallCredentialType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fromPlugin("FROM_PLUGIN"),
  gceVm("GCE_VM"),
  invalid("INVALID");

  static CallCredentialsCallCredentialType fromValue(String value) =>
      switch (value) {
        "FROM_PLUGIN" => .fromPlugin,
        "GCE_VM" => .gceVm,
        "INVALID" => .invalid,
        _ => throw ArgumentError(
          'Unknown CallCredentialsCallCredentialType value: $value',
        ),
      };
}
