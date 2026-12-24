// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClusterConfigWorkerFlexibleConfig({
  /// The boot disk size in GB.
  /// Changing this forces a new resource to be created.
  /// - - -
  final pulumi.Input<int?>? bootDiskSizeGb,

  /// The number of vCPUs per instance. Must be a power of 2
  /// (2, 4, 8, 16, or 32). Changing this forces a new resource to be created.
  required final pulumi.Input<int> coreCount,

  /// Controls the hardware class for the flexible instance group.
  /// Allowed values are `"STANDARD"` and `"PERFORMANCE"`. Defaults to `"STANDARD"`.
  /// Changing this forces a new resource to be created.
  final pulumi.Input<String?>? hardwareClass,

  /// Specifies the number of worker instances to create.
  /// Represents the desired capacity of the group and is updatable in place.
  required final pulumi.Input<int> numInstances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootDiskSizeGb': ?bootDiskSizeGb,
      'coreCount': coreCount,
      'hardwareClass': ?hardwareClass,
      'numInstances': numInstances,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bootDiskSizeGb: pulumi.decodeOptionalInput(
        map['bootDiskSizeGb'],
        pulumi.decodeInt,
      ),
      coreCount: pulumi.decodeInput(map['coreCount'], pulumi.decodeInt),
      hardwareClass: pulumi.decodeOptionalInput(
        map['hardwareClass'],
        pulumi.decodeString,
      ),
      numInstances: pulumi.decodeInput(map['numInstances'], pulumi.decodeInt),
    );
  }
}
