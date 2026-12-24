import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of authentication used to connect to the REST service.
enum RestServiceAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  anonymous("Anonymous"),
  basic("Basic"),
  aadServicePrincipal("AadServicePrincipal"),
  managedServiceIdentity("ManagedServiceIdentity"),
  oAuth2ClientCredential("OAuth2ClientCredential");

  static RestServiceAuthenticationType fromValue(String value) =>
      switch (value) {
        "Anonymous" => .anonymous,
        "Basic" => .basic,
        "AadServicePrincipal" => .aadServicePrincipal,
        "ManagedServiceIdentity" => .managedServiceIdentity,
        "OAuth2ClientCredential" => .oAuth2ClientCredential,
        _ => throw ArgumentError(
          'Unknown RestServiceAuthenticationType value: $value',
        ),
      };
}
