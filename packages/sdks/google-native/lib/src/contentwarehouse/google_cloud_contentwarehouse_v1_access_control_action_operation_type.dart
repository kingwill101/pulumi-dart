import 'package:pulumi/pulumi.dart' as pulumi;

/// Identifies the type of operation.
enum GoogleCloudContentwarehouseV1AccessControlActionOperationType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unknown("UNKNOWN"),
  addPolicyBinding("ADD_POLICY_BINDING"),
  removePolicyBinding("REMOVE_POLICY_BINDING"),
  replacePolicyBinding("REPLACE_POLICY_BINDING");

  static GoogleCloudContentwarehouseV1AccessControlActionOperationType
  fromValue(String value) => switch (value) {
    "UNKNOWN" => .unknown,
    "ADD_POLICY_BINDING" => .addPolicyBinding,
    "REMOVE_POLICY_BINDING" => .removePolicyBinding,
    "REPLACE_POLICY_BINDING" => .replacePolicyBinding,
    _ => throw ArgumentError(
      'Unknown GoogleCloudContentwarehouseV1AccessControlActionOperationType value: $value',
    ),
  };
}
