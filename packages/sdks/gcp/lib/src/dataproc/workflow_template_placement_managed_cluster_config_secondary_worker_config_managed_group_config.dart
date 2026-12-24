// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigManagedGroupConfig({
  /// Output only. The name of the Instance Group Manager for this group.
  final pulumi.Input<String?>? instanceGroupManagerName,

  /// Output only. The name of the Instance Template used for the Managed Instance Group.
  final pulumi.Input<String?>? instanceTemplateName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceGroupManagerName': ?instanceGroupManagerName,
      'instanceTemplateName': ?instanceTemplateName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceGroupManagerName: pulumi.decodeOptionalInput(
        map['instanceGroupManagerName'],
        pulumi.decodeString,
      ),
      instanceTemplateName: pulumi.decodeOptionalInput(
        map['instanceTemplateName'],
        pulumi.decodeString,
      ),
    );
  }
}
