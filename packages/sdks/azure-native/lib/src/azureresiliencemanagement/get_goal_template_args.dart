// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azureresiliencemanagement_get_goal_template_args_doc}
/// Arguments for getGoalTemplate.
/// {@endtemplate}
/// {@macro pulumi_azureresiliencemanagement_get_goal_template_args_doc}
class const GetGoalTemplateArgs({
  /// The name of the goalTemplate
  required final pulumi.Input<String> goalTemplateName,

  /// The name of the service group.
  required final pulumi.Input<String> serviceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goalTemplateName': goalTemplateName,
      'serviceGroupName': serviceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goalTemplateName: pulumi.decodeInput(
        map['goalTemplateName'],
        pulumi.decodeString,
      ),
      serviceGroupName: pulumi.decodeInput(
        map['serviceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
