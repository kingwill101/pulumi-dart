import 'package:pulumi/pulumi.dart' as pulumi;

enum EnterpriseCrmEventbusProtoTaskMetadataExternalCategory(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unspecifiedExternalCategory("UNSPECIFIED_EXTERNAL_CATEGORY"),
  core("CORE"),
  connectors("CONNECTORS"),
  externalHttp("EXTERNAL_HTTP"),
  externalIntegrationServices("EXTERNAL_INTEGRATION_SERVICES"),
  externalCustomerActions("EXTERNAL_CUSTOMER_ACTIONS"),
  externalFlowControl("EXTERNAL_FLOW_CONTROL"),
  externalWorkspace("EXTERNAL_WORKSPACE"),
  externalSecurity("EXTERNAL_SECURITY"),
  externalDatabases("EXTERNAL_DATABASES"),
  externalAnalytics("EXTERNAL_ANALYTICS"),
  externalByoc("EXTERNAL_BYOC"),
  externalByot("EXTERNAL_BYOT"),
  externalArtificialInteligence("EXTERNAL_ARTIFICIAL_INTELIGENCE"),
  externalDataManipulation("EXTERNAL_DATA_MANIPULATION");

  static EnterpriseCrmEventbusProtoTaskMetadataExternalCategory fromValue(
    String value,
  ) => switch (value) {
    "UNSPECIFIED_EXTERNAL_CATEGORY" => .unspecifiedExternalCategory,
    "CORE" => .core,
    "CONNECTORS" => .connectors,
    "EXTERNAL_HTTP" => .externalHttp,
    "EXTERNAL_INTEGRATION_SERVICES" => .externalIntegrationServices,
    "EXTERNAL_CUSTOMER_ACTIONS" => .externalCustomerActions,
    "EXTERNAL_FLOW_CONTROL" => .externalFlowControl,
    "EXTERNAL_WORKSPACE" => .externalWorkspace,
    "EXTERNAL_SECURITY" => .externalSecurity,
    "EXTERNAL_DATABASES" => .externalDatabases,
    "EXTERNAL_ANALYTICS" => .externalAnalytics,
    "EXTERNAL_BYOC" => .externalByoc,
    "EXTERNAL_BYOT" => .externalByot,
    "EXTERNAL_ARTIFICIAL_INTELIGENCE" => .externalArtificialInteligence,
    "EXTERNAL_DATA_MANIPULATION" => .externalDataManipulation,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmEventbusProtoTaskMetadataExternalCategory value: $value',
    ),
  };
}
