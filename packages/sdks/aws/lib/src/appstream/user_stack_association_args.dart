// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appstream_user_stack_association_user_stack_association_args_doc}
/// The set of arguments for UserStackAssociation.
/// {@endtemplate}
/// {@macro pulumi_appstream_user_stack_association_user_stack_association_args_doc}
class const UserStackAssociationArgs({
  /// Authentication type for the user.
  required final pulumi.Input<String> authenticationType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether a welcome email is sent to a user after the user is created in the user pool.
  final pulumi.Input<bool?>? sendEmailNotification,

  /// Name of the stack that is associated with the user.
  required final pulumi.Input<String> stackName,

  /// Email address of the user who is associated with the stack.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': authenticationType,
      'region': ?region,
      'sendEmailNotification': ?sendEmailNotification,
      'stackName': stackName,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sendEmailNotification: pulumi.decodeOptionalInput(
        map['sendEmailNotification'],
        pulumi.decodeBool,
      ),
      stackName: pulumi.decodeInput(map['stackName'], pulumi.decodeString),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
