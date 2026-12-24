// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_tag.dart';

/// {@template pulumi_autoscaling_tag_tag_args_doc}
/// The set of arguments for Tag.
/// {@endtemplate}
/// {@macro pulumi_autoscaling_tag_tag_args_doc}
class const TagArgs({
  /// Name of the Auto Scaling group to apply the tag to.
  required final pulumi.Input<String> autoscalingGroupName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Tag to create. The `tag` block is documented below.
  required final pulumi.Input<TagTag> tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingGroupName': autoscalingGroupName,
      'region': ?region,
      'tag': pulumi.Input.mapInputValue<TagTag, Map<String, dynamic>>(
        tag,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingGroupName: pulumi.decodeInput(
        map['autoscalingGroupName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tag: pulumi.decodeObjectInput(map['tag'], TagTag.fromMap),
    );
  }
}
