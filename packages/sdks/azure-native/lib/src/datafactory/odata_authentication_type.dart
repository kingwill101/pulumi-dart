import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of authentication used to connect to the OData service.
enum ODataAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  anonymous("Anonymous"),
  windows("Windows"),
  aadServicePrincipal("AadServicePrincipal"),
  managedServiceIdentity("ManagedServiceIdentity");

  static ODataAuthenticationType fromValue(String value) => switch (value) {
    "Basic" => .basic,
    "Anonymous" => .anonymous,
    "Windows" => .windows,
    "AadServicePrincipal" => .aadServicePrincipal,
    "ManagedServiceIdentity" => .managedServiceIdentity,
    _ => throw ArgumentError('Unknown ODataAuthenticationType value: $value'),
  };
}
