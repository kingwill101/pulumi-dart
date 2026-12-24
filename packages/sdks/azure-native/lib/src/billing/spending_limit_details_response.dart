// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The billing profile spending limit.
class const SpendingLimitDetailsResponse({
  /// The initial amount for the billing profile.
  final pulumi.Input<double?>? amount,

  /// The currency in which the charges for the billing profile are billed.
  final pulumi.Input<String?>? currency,

  /// The date when this spending limit is no longer in effect.
  final pulumi.Input<String?>? endDate,

  /// The date when this spending limit goes into effect.
  final pulumi.Input<String?>? startDate,

  /// The status of current spending limit.
  final pulumi.Input<String?>? status,

  /// The type of spending limit.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amount': ?amount,
      'currency': ?currency,
      'endDate': ?endDate,
      'startDate': ?startDate,
      'status': ?status,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeOptionalInput(map['amount'], pulumi.decodeNumber),
      currency: pulumi.decodeOptionalInput(
        map['currency'],
        pulumi.decodeString,
      ),
      endDate: pulumi.decodeOptionalInput(map['endDate'], pulumi.decodeString),
      startDate: pulumi.decodeOptionalInput(
        map['startDate'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
