// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionInstanceGroupManagerVersionTargetSize({
  /// , The number of instances which are managed for this version. Conflicts with `percent`.
  final pulumi.Input<int?>? fixed,

  /// , The number of instances (calculated as percentage) which are managed for this version. Conflicts with `fixed`.
  /// Note that when using `percent`, rounding will be in favor of explicitly set `targetSize` values; a managed instance group with 2 instances and 2 `version`s,
  /// one of which has a `target_size.percent` of `60` will create 2 instances of that `version`.
  final pulumi.Input<int?>? percent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fixed': ?fixed, 'percent': ?percent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixed: pulumi.decodeOptionalInput(map['fixed'], pulumi.decodeInt),
      percent: pulumi.decodeOptionalInput(map['percent'], pulumi.decodeInt),
    );
  }
}
