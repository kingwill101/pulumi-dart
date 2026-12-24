// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_macie2_invitation_accepter_invitation_accepter_args_doc}
/// The set of arguments for InvitationAccepter.
/// {@endtemplate}
/// {@macro pulumi_macie2_invitation_accepter_invitation_accepter_args_doc}
class const InvitationAccepterArgs({
  /// AWS account ID for the account that sent the invitation.
  required final pulumi.Input<String> administratorAccountId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorAccountId': administratorAccountId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorAccountId: pulumi.decodeInput(
        map['administratorAccountId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
