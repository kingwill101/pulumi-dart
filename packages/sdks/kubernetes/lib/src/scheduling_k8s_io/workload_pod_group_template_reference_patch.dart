// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// WorkloadPodGroupTemplateReference references the PodGroupTemplate within the Workload object.
class const WorkloadPodGroupTemplateReferencePatch({
  /// PodGroupTemplateName defines the PodGroupTemplate name within the Workload object.
  final pulumi.Input<String?>? podGroupTemplateName,

  /// WorkloadName defines the name of the Workload object.
  final pulumi.Input<String?>? workloadName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'podGroupTemplateName': ?podGroupTemplateName,
      'workloadName': ?workloadName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      podGroupTemplateName: pulumi.decodeOptionalInput(
        map['podGroupTemplateName'],
        pulumi.decodeString,
      ),
      workloadName: pulumi.decodeOptionalInput(
        map['workloadName'],
        pulumi.decodeString,
      ),
    );
  }
}
