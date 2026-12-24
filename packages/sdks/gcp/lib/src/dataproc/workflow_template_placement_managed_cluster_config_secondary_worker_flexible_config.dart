// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerFlexibleConfig({
  /// Size of the boot disk in GB for each instance in the instance group.
  final pulumi.Input<int?>? bootDiskSizeGb,

  /// The core count for each instance in the instance group.
  final pulumi.Input<int?>? coreCount,

  /// The hardware class of instances in the instance group. Possible values: `HARDWARE_CLASS_UNSPECIFIED`, `STANDARD`, `PERFORMANCE`.
  final pulumi.Input<String?>? hardwareClass,

  /// Number of instances in the instance group.
  final pulumi.Input<int?>? numInstances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootDiskSizeGb': ?bootDiskSizeGb,
      'coreCount': ?coreCount,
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
      coreCount: pulumi.decodeOptionalInput(map['coreCount'], pulumi.decodeInt),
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
