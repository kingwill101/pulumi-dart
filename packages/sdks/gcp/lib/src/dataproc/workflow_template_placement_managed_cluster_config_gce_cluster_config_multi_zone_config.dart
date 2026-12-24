// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowTemplatePlacementManagedClusterConfigGceClusterConfigMultiZoneConfig({
  /// Specifies the target shape of the cluster. Possible values: `TARGET_SHAPE_UNSPECIFIED`, `ANY`.
  final pulumi.Input<String?>? targetShape,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'targetShape': ?targetShape};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetShape: pulumi.decodeOptionalInput(
        map['targetShape'],
        pulumi.decodeString,
      ),
    );
  }
}
