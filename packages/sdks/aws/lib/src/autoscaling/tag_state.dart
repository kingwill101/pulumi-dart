// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_tag.dart';

/// Input properties used for looking up and filtering Tag resources.
class const TagState({
  /// Name of the Auto Scaling group to apply the tag to.
  final pulumi.Input<String?>? autoscalingGroupName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Tag to create. The `tag` block is documented below.
  final pulumi.Input<TagTag?>? tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingGroupName': ?autoscalingGroupName,
      'region': ?region,
      'tag': ?pulumi.Input.mapOptionalInputValue<TagTag, Map<String, dynamic>>(
        tag,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingGroupName: pulumi.decodeOptionalInput(
        map['autoscalingGroupName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tag: pulumi.decodeOptionalObjectInput(map['tag'], TagTag.fromMap),
    );
  }
}
