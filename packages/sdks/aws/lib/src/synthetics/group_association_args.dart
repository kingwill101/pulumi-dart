// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synthetics_group_association_group_association_args_doc}
/// The set of arguments for GroupAssociation.
/// {@endtemplate}
/// {@macro pulumi_synthetics_group_association_group_association_args_doc}
class const GroupAssociationArgs({
  /// ARN of the canary.
  required final pulumi.Input<String> canaryArn,

  /// Name of the group that the canary will be associated with.
  required final pulumi.Input<String> groupName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canaryArn': canaryArn,
      'groupName': groupName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canaryArn: pulumi.decodeInput(map['canaryArn'], pulumi.decodeString),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
