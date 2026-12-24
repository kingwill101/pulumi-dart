import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of update process. You can specify either PROACTIVE so that the MIG automatically updates VMs to the latest configurations or OPPORTUNISTIC so that you can select the VMs that you want to update.
enum InstanceGroupManagerUpdatePolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  opportunistic("OPPORTUNISTIC"),
  proactive("PROACTIVE");

  static InstanceGroupManagerUpdatePolicyType fromValue(String value) =>
      switch (value) {
        "OPPORTUNISTIC" => .opportunistic,
        "PROACTIVE" => .proactive,
        _ => throw ArgumentError(
          'Unknown InstanceGroupManagerUpdatePolicyType value: $value',
        ),
      };
}
