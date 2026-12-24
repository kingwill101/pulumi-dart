// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'human_task_uiui_template.dart';

/// {@template pulumi_sagemaker_human_task_ui_human_task_uiargs_doc}
/// The set of arguments for HumanTaskUI.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_human_task_ui_human_task_uiargs_doc}
class const HumanTaskUIArgs({
  /// The name of the Human Task UI.
  required final pulumi.Input<String> humanTaskUiName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Liquid template for the worker user interface. See UI Template below.
  required final pulumi.Input<HumanTaskUIUiTemplate> uiTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'humanTaskUiName': humanTaskUiName,
      'region': ?region,
      'tags': ?tags,
      'uiTemplate':
          pulumi.Input.mapInputValue<
            HumanTaskUIUiTemplate,
            Map<String, dynamic>
          >(uiTemplate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      humanTaskUiName: pulumi.decodeInput(
        map['humanTaskUiName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uiTemplate: pulumi.decodeObjectInput(
        map['uiTemplate'],
        HumanTaskUIUiTemplate.fromMap,
      ),
    );
  }
}
