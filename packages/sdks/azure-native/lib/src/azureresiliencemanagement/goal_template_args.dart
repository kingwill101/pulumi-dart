// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'goal_template_properties.dart';

/// {@template pulumi_azureresiliencemanagement_goal_template_args_doc}
/// The set of arguments for GoalTemplate.
/// {@endtemplate}
/// {@macro pulumi_azureresiliencemanagement_goal_template_args_doc}
class const GoalTemplateArgs({
  /// The name of the goalTemplate
  final pulumi.Input<String?>? goalTemplateName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<GoalTemplateProperties?>? properties,

  /// The name of the service group.
  required final pulumi.Input<String> serviceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goalTemplateName': ?goalTemplateName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            GoalTemplateProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'serviceGroupName': serviceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goalTemplateName: pulumi.decodeOptionalInput(
        map['goalTemplateName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        GoalTemplateProperties.fromMap,
      ),
      serviceGroupName: pulumi.decodeInput(
        map['serviceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
