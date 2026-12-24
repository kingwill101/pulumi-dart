// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering InviteAccepter resources.
class const InviteAccepterState({
  /// Detector ID of the member GuardDuty account.
  final pulumi.Input<String?>? detectorId,

  /// AWS account ID for primary account.
  final pulumi.Input<String?>? masterAccountId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detectorId': ?detectorId,
      'masterAccountId': ?masterAccountId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detectorId: pulumi.decodeOptionalInput(
        map['detectorId'],
        pulumi.decodeString,
      ),
      masterAccountId: pulumi.decodeOptionalInput(
        map['masterAccountId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
