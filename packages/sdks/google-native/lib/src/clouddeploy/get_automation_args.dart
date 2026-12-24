// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_clouddeploy_v1_get_automation_args_doc}
/// Arguments for getAutomation.
/// {@endtemplate}
/// {@macro pulumi_clouddeploy_v1_get_automation_args_doc}
class const GetAutomationArgs({
  required final pulumi.Input<String> automationId,
  required final pulumi.Input<String> deliveryPipelineId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationId': automationId,
      'deliveryPipelineId': deliveryPipelineId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationId: pulumi.decodeInput(
        map['automationId'],
        pulumi.decodeString,
      ),
      deliveryPipelineId: pulumi.decodeInput(
        map['deliveryPipelineId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
