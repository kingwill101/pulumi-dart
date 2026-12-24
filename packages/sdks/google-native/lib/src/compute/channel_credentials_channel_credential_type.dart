import 'package:pulumi/pulumi.dart' as pulumi;

/// The channel credentials to access the SDS server. This field can be set to one of the following: CERTIFICATES: Use TLS certificates to access the SDS server. GCE_VM: Use local GCE VM credentials to access the SDS server.
enum ChannelCredentialsChannelCredentialType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  certificates("CERTIFICATES"),
  gceVm("GCE_VM"),
  invalid("INVALID");

  static ChannelCredentialsChannelCredentialType fromValue(String value) =>
      switch (value) {
        "CERTIFICATES" => .certificates,
        "GCE_VM" => .gceVm,
        "INVALID" => .invalid,
        _ => throw ArgumentError(
          'Unknown ChannelCredentialsChannelCredentialType value: $value',
        ),
      };
}
