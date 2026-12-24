// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Group resources.
class const GroupState({
  /// Timestamp when the group was disabled from WorkMail use.
  final pulumi.Input<String?>? disabledDate,

  /// Primary email address used to register the group with WorkMail.
  final pulumi.Input<String?>? email,

  /// Timestamp when the group was enabled for WorkMail use.
  final pulumi.Input<String?>? enabledDate,

  /// Identifier of the group.
  final pulumi.Input<String?>? groupId,

  /// Whether to hide the group from the global address list.
  final pulumi.Input<bool?>? hiddenFromGlobalAddressList,

  /// Name of the group.
  final pulumi.Input<String?>? name,

  /// Identifier of the WorkMail organization where the group is managed.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? organizationId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Current WorkMail state of the group.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabledDate': ?disabledDate,
      'email': ?email,
      'enabledDate': ?enabledDate,
      'groupId': ?groupId,
      'hiddenFromGlobalAddressList': ?hiddenFromGlobalAddressList,
      'name': ?name,
      'organizationId': ?organizationId,
      'region': ?region,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabledDate: pulumi.decodeOptionalInput(
        map['disabledDate'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      enabledDate: pulumi.decodeOptionalInput(
        map['enabledDate'],
        pulumi.decodeString,
      ),
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      hiddenFromGlobalAddressList: pulumi.decodeOptionalInput(
        map['hiddenFromGlobalAddressList'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
