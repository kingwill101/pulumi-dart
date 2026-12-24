import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify the credential type (key or cert) is used for service principal.
enum ODataAadServicePrincipalCredentialType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  servicePrincipalKey("ServicePrincipalKey"),
  servicePrincipalCert("ServicePrincipalCert");

  static ODataAadServicePrincipalCredentialType fromValue(String value) =>
      switch (value) {
        "ServicePrincipalKey" => .servicePrincipalKey,
        "ServicePrincipalCert" => .servicePrincipalCert,
        _ => throw ArgumentError(
          'Unknown ODataAadServicePrincipalCredentialType value: $value',
        ),
      };
}
