// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering UserStackAssociation resources.
class const UserStackAssociationState({
  /// Authentication type for the user.
  final pulumi.Input<String?>? authenticationType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether a welcome email is sent to a user after the user is created in the user pool.
  final pulumi.Input<bool?>? sendEmailNotification,

  /// Name of the stack that is associated with the user.
  final pulumi.Input<String?>? stackName,

  /// Email address of the user who is associated with the stack.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': ?authenticationType,
      'region': ?region,
      'sendEmailNotification': ?sendEmailNotification,
      'stackName': ?stackName,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sendEmailNotification: pulumi.decodeOptionalInput(
        map['sendEmailNotification'],
        pulumi.decodeBool,
      ),
      stackName: pulumi.decodeOptionalInput(
        map['stackName'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
