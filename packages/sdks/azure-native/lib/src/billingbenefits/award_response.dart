// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'commitment_response.dart';

/// Award details for milestone completion
class const AwardResponse({
  /// Points to BalanceVersion document that indicates the remaining commitment balance when the credit was created.
  required final pulumi.Input<double> balanceVersion,

  /// Credit amount to be awarded
  final pulumi.Input<CommitmentResponse?>? credit,

  /// Duration for which the benefit is active. Will be in format P{int}M or P{int}Y. Any values representing up to 12 years are valid. Upper limit examples: P144M, P12Y.
  final pulumi.Input<String?>? duration,

  /// End date when the credit expires
  final pulumi.Input<String?>? endAt,

  /// Resource ID for the awarded credit.
  required final pulumi.Input<String> resourceId,

  /// Start date when the credit becomes effective
  final pulumi.Input<String?>? startAt,

  /// This is the globally unique identifier of the credit which will not change for its lifetime.
  required final pulumi.Input<String> systemId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'balanceVersion': balanceVersion,
      'credit':
          ?pulumi.Input.mapOptionalInputValue<
            CommitmentResponse,
            Map<String, dynamic>
          >(credit, (value) => value.toMap()),
      'duration': ?duration,
      'endAt': ?endAt,
      'resourceId': resourceId,
      'startAt': ?startAt,
      'systemId': systemId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      balanceVersion: pulumi.decodeInput(
        map['balanceVersion'],
        pulumi.decodeNumber,
      ),
      credit: pulumi.decodeOptionalObjectInput(
        map['credit'],
        CommitmentResponse.fromMap,
      ),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      endAt: pulumi.decodeOptionalInput(map['endAt'], pulumi.decodeString),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      startAt: pulumi.decodeOptionalInput(map['startAt'], pulumi.decodeString),
      systemId: pulumi.decodeInput(map['systemId'], pulumi.decodeString),
    );
  }
}
