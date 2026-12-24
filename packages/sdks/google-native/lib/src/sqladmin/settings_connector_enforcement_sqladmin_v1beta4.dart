import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies if connections must use Cloud SQL connectors. Option values include the following: `NOT_REQUIRED` (Cloud SQL instances can be connected without Cloud SQL Connectors) and `REQUIRED` (Only allow connections that use Cloud SQL Connectors) Note that using REQUIRED disables all existing authorized networks. If this field is not specified when creating a new instance, NOT_REQUIRED is used. If this field is not specified when patching or updating an existing instance, it is left unchanged in the instance.
enum SettingsConnectorEnforcementSqladminV1beta4(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  connectorEnforcementUnspecified("CONNECTOR_ENFORCEMENT_UNSPECIFIED"),
  notRequired("NOT_REQUIRED"),
  required("REQUIRED");

  static SettingsConnectorEnforcementSqladminV1beta4 fromValue(String value) =>
      switch (value) {
        "CONNECTOR_ENFORCEMENT_UNSPECIFIED" => .connectorEnforcementUnspecified,
        "NOT_REQUIRED" => .notRequired,
        "REQUIRED" => .required,
        _ => throw ArgumentError(
          'Unknown SettingsConnectorEnforcementSqladminV1beta4 value: $value',
        ),
      };
}
