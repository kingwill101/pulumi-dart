// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowTemplatePlacementManagedClusterConfigAutoscalingConfig({
  /// The autoscaling policy used by the cluster. Only resource names including projectid and location (region) are valid. Examples: * `https://www.googleapis.com/compute/v1/projects/` Note that the policy must be in the same project and Dataproc region.
  final pulumi.Input<String?>? policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policy': ?policy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
    );
  }
}
