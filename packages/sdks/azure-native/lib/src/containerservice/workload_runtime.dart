import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines the type of workload a node can run.
enum WorkloadRuntime(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOCIContainer("OCIContainer"),
  valueWasmWasi("WasmWasi"),
  valueKataVmIsolation("KataVmIsolation");

  static WorkloadRuntime fromValue(String value) => switch (value) {
    "OCIContainer" => .valueOCIContainer,
    "WasmWasi" => .valueWasmWasi,
    "KataVmIsolation" => .valueKataVmIsolation,
    _ => throw ArgumentError('Unknown WorkloadRuntime value: $value'),
  };
}
