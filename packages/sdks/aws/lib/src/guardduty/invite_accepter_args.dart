// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_guardduty_invite_accepter_invite_accepter_args_doc}
/// The set of arguments for InviteAccepter.
/// {@endtemplate}
/// {@macro pulumi_guardduty_invite_accepter_invite_accepter_args_doc}
class const InviteAccepterArgs({
  /// Detector ID of the member GuardDuty account.
  required final pulumi.Input<String> detectorId,

  /// AWS account ID for primary account.
  required final pulumi.Input<String> masterAccountId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detectorId': detectorId,
      'masterAccountId': masterAccountId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detectorId: pulumi.decodeInput(map['detectorId'], pulumi.decodeString),
      masterAccountId: pulumi.decodeInput(
        map['masterAccountId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
