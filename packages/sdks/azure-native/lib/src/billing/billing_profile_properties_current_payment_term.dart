// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The current payment term of the billing profile.
class const BillingProfilePropertiesCurrentPaymentTerm({
  /// The date on when the defined 'Payment Term' will end and is always in UTC.
  final pulumi.Input<String?>? endDate,

  /// The date on when the defined 'Payment Term' will be effective from and is always in UTC.
  final pulumi.Input<String?>? startDate,

  /// Represents duration in netXX format. Always in days.
  final pulumi.Input<String?>? term,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endDate': ?endDate,
      'startDate': ?startDate,
      'term': ?term,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endDate: pulumi.decodeOptionalInput(map['endDate'], pulumi.decodeString),
      startDate: pulumi.decodeOptionalInput(
        map['startDate'],
        pulumi.decodeString,
      ),
      term: pulumi.decodeOptionalInput(map['term'], pulumi.decodeString),
    );
  }
}
