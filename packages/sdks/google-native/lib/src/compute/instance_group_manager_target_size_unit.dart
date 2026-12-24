import 'package:pulumi/pulumi.dart' as pulumi;

/// The unit of measure for the target size.
enum InstanceGroupManagerTargetSizeUnit(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  instance("INSTANCE"),
  vcpu("VCPU");

  static InstanceGroupManagerTargetSizeUnit fromValue(String value) =>
      switch (value) {
        "INSTANCE" => .instance,
        "VCPU" => .vcpu,
        _ => throw ArgumentError(
          'Unknown InstanceGroupManagerTargetSizeUnit value: $value',
        ),
      };
}
