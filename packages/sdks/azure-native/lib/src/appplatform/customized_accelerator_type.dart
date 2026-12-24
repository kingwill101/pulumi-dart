import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the customized accelerator.
enum CustomizedAcceleratorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAccelerator("Accelerator"),
  valueFragment("Fragment");

  static CustomizedAcceleratorType fromValue(String value) => switch (value) {
    "Accelerator" => .valueAccelerator,
    "Fragment" => .valueFragment,
    _ => throw ArgumentError('Unknown CustomizedAcceleratorType value: $value'),
  };
}
