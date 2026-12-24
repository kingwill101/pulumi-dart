// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityhub_action_target_action_target_args_doc}
/// The set of arguments for ActionTarget.
/// {@endtemplate}
/// {@macro pulumi_securityhub_action_target_action_target_args_doc}
class const ActionTargetArgs({
  /// The name of the custom action target.
  required final pulumi.Input<String> description,

  /// The ID for the custom action target.
  required final pulumi.Input<String> identifier,

  /// The description for the custom action target.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'identifier': identifier,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
