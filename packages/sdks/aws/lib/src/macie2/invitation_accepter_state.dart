// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering InvitationAccepter resources.
class const InvitationAccepterState({
  /// AWS account ID for the account that sent the invitation.
  final pulumi.Input<String?>? administratorAccountId,

  /// Unique identifier for the invitation.
  final pulumi.Input<String?>? invitationId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorAccountId': ?administratorAccountId,
      'invitationId': ?invitationId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorAccountId: pulumi.decodeOptionalInput(
        map['administratorAccountId'],
        pulumi.decodeString,
      ),
      invitationId: pulumi.decodeOptionalInput(
        map['invitationId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
