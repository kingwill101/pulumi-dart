// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_alb_get_target_group_get_target_group_args_doc}
/// Arguments for getTargetGroup.
/// {@endtemplate}
/// {@macro pulumi_alb_get_target_group_get_target_group_args_doc}
class const GetTargetGroupArgs({
  /// Full ARN of the target group.
  final pulumi.Input<String?>? arn,
  final pulumi.Input<String?>? loadBalancingAnomalyMitigation,

  /// Unique name of the target group.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Mapping of tags, each pair of which must exactly match a pair on the desired target group.
  ///
  /// &gt; **NOTE:** When both `arn` and `name` are specified, `arn` takes precedence. `tags` has the lowest precedence.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'loadBalancingAnomalyMitigation': ?loadBalancingAnomalyMitigation,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      loadBalancingAnomalyMitigation: pulumi.decodeOptionalInput(
        map['loadBalancingAnomalyMitigation'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
