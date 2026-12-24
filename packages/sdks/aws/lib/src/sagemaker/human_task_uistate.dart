// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'human_task_uiui_template.dart';

/// Input properties used for looking up and filtering HumanTaskUI resources.
class const HumanTaskUIState({
  /// ARN assigned by AWS to this Human Task UI.
  final pulumi.Input<String?>? arn,

  /// The name of the Human Task UI.
  final pulumi.Input<String?>? humanTaskUiName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The Liquid template for the worker user interface. See UI Template below.
  final pulumi.Input<HumanTaskUIUiTemplate?>? uiTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'humanTaskUiName': ?humanTaskUiName,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'uiTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            HumanTaskUIUiTemplate,
            Map<String, dynamic>
          >(uiTemplate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      humanTaskUiName: pulumi.decodeOptionalInput(
        map['humanTaskUiName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uiTemplate: pulumi.decodeOptionalObjectInput(
        map['uiTemplate'],
        HumanTaskUIUiTemplate.fromMap,
      ),
    );
  }
}
