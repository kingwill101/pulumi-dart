// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClusterConfigSecondaryWorkerFlexibleConfig({
  /// The boot disk size in GB. Changing this on an existing
  /// secondary worker group forces a new resource to be created.
  /// - - -
  final pulumi.Input<int?>? bootDiskSizeGb,

  /// The number of vCPUs per instance. Must be a power of 2
  /// (2, 4, 8, 16, or 32). Changing this on an existing secondary worker group forces a new resource to be created.
  required final pulumi.Input<int> coreCount,

  /// Controls the hardware class for the flexible instance group.
  /// Allowed values are `"STANDARD"` and `"PERFORMANCE"`. Defaults to `"STANDARD"`.
  /// Changing this on an existing secondary worker group forces a new resource to be created.
  final pulumi.Input<String?>? hardwareClass,

  /// Specifies the number of secondary worker instances to create.
  /// Defaults to `0`; can be scaled down to `0`; updatable in place.
  final pulumi.Input<int?>? numInstances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootDiskSizeGb': ?bootDiskSizeGb,
      'coreCount': coreCount,
      'hardwareClass': ?hardwareClass,
      'numInstances': ?numInstances,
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
      numInstances: pulumi.decodeOptionalInput(
        map['numInstances'],
        pulumi.decodeInt,
      ),
    );
  }
}
