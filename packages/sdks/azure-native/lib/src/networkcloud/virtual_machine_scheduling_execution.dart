import 'package:pulumi/pulumi.dart' as pulumi;

/// The indicator of whether the hint is a hard or soft requirement during scheduling.
enum VirtualMachineSchedulingExecution(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHard("Hard"),
  valueSoft("Soft");

  static VirtualMachineSchedulingExecution fromValue(String value) =>
      switch (value) {
        "Hard" => .valueHard,
        "Soft" => .valueSoft,
        _ => throw ArgumentError(
          'Unknown VirtualMachineSchedulingExecution value: $value',
        ),
      };
}
