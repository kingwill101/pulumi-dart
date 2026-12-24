import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines behaviour of using instances from standby pool to resize MIG.
enum InstanceGroupManagerStandbyPolicyMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  manual("MANUAL"),
  scaleOutPool("SCALE_OUT_POOL");

  static InstanceGroupManagerStandbyPolicyMode fromValue(String value) =>
      switch (value) {
        "MANUAL" => .manual,
        "SCALE_OUT_POOL" => .scaleOutPool,
        _ => throw ArgumentError(
          'Unknown InstanceGroupManagerStandbyPolicyMode value: $value',
        ),
      };
}
