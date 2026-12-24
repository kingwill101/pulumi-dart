// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'commitment_response.dart';

/// MACC shortfall
class const ShortfallResponse({
  /// Points to BalanceVersion document that indicates the remaining commitment balance when the credit was created.
  final pulumi.Input<double?>? balanceVersion,

  /// Shortfall amount with grain.
  final pulumi.Input<CommitmentResponse?>? charge,

  /// End DateTime in UTC.
  final pulumi.Input<String?>? endAt,

  /// Represents catalog UPN.
  final pulumi.Input<String?>? productCode,

  /// Fully-qualified resource identifier of the credits associated with the shortfall.
  final pulumi.Input<String?>? resourceId,

  /// Start DateTime.
  final pulumi.Input<String?>? startAt,

  /// This is an identifier of the shortfall which will not change for its lifetime.
  final pulumi.Input<String?>? systemId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'balanceVersion': ?balanceVersion,
      'charge':
          ?pulumi.Input.mapOptionalInputValue<
            CommitmentResponse,
            Map<String, dynamic>
          >(charge, (value) => value.toMap()),
      'endAt': ?endAt,
      'productCode': ?productCode,
      'resourceId': ?resourceId,
      'startAt': ?startAt,
      'systemId': ?systemId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      balanceVersion: pulumi.decodeOptionalInput(
        map['balanceVersion'],
        pulumi.decodeNumber,
      ),
      charge: pulumi.decodeOptionalObjectInput(
        map['charge'],
        CommitmentResponse.fromMap,
      ),
      endAt: pulumi.decodeOptionalInput(map['endAt'], pulumi.decodeString),
      productCode: pulumi.decodeOptionalInput(
        map['productCode'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      startAt: pulumi.decodeOptionalInput(map['startAt'], pulumi.decodeString),
      systemId: pulumi.decodeOptionalInput(
        map['systemId'],
        pulumi.decodeString,
      ),
    );
  }
}
