// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GroupAssociation resources.
class const GroupAssociationState({
  /// ARN of the canary.
  final pulumi.Input<String?>? canaryArn,
  final pulumi.Input<String?>? groupArn,

  /// ID of the Group.
  final pulumi.Input<String?>? groupId,

  /// Name of the group that the canary will be associated with.
  final pulumi.Input<String?>? groupName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canaryArn': ?canaryArn,
      'groupArn': ?groupArn,
      'groupId': ?groupId,
      'groupName': ?groupName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canaryArn: pulumi.decodeOptionalInput(
        map['canaryArn'],
        pulumi.decodeString,
      ),
      groupArn: pulumi.decodeOptionalInput(
        map['groupArn'],
        pulumi.decodeString,
      ),
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      groupName: pulumi.decodeOptionalInput(
        map['groupName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
