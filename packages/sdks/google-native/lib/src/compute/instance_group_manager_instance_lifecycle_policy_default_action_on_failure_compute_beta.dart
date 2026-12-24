import 'package:pulumi/pulumi.dart' as pulumi;

/// The action that a MIG performs on a failed or an unhealthy VM. A VM is marked as unhealthy when the application running on that VM fails a health check. Valid values are - REPAIR (default): MIG automatically repairs a failed or an unhealthy VM by recreating it. For more information, see About repairing VMs in a MIG. - DO_NOTHING: MIG does not repair a failed or an unhealthy VM.
enum InstanceGroupManagerInstanceLifecyclePolicyDefaultActionOnFailureComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  delete("DELETE"),
  doNothing("DO_NOTHING"),
  repair("REPAIR");

  static InstanceGroupManagerInstanceLifecyclePolicyDefaultActionOnFailureComputeBeta
  fromValue(String value) => switch (value) {
    "DELETE" => .delete,
    "DO_NOTHING" => .doNothing,
    "REPAIR" => .repair,
    _ => throw ArgumentError(
      'Unknown InstanceGroupManagerInstanceLifecyclePolicyDefaultActionOnFailureComputeBeta value: $value',
    ),
  };
}
