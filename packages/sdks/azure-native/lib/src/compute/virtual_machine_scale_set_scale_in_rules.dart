import 'package:pulumi/pulumi.dart' as pulumi;

enum VirtualMachineScaleSetScaleInRules(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  oldestVM("OldestVM"),
  newestVM("NewestVM");

  static VirtualMachineScaleSetScaleInRules fromValue(String value) =>
      switch (value) {
        "Default" => .default_,
        "OldestVM" => .oldestVM,
        "NewestVM" => .newestVM,
        _ => throw ArgumentError(
          'Unknown VirtualMachineScaleSetScaleInRules value: $value',
        ),
      };
}
