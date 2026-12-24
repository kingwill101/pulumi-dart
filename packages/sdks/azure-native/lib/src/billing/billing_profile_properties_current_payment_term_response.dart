// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The current payment term of the billing profile.
class const BillingProfilePropertiesCurrentPaymentTermResponse({
  /// The date on when the defined 'Payment Term' will end and is always in UTC.
  final pulumi.Input<String?>? endDate,

  /// Indicates payment term is the standard payment term.
  required final pulumi.Input<bool> isDefault,

  /// The date on when the defined 'Payment Term' will be effective from and is always in UTC.
  final pulumi.Input<String?>? startDate,

  /// Represents duration in netXX format. Always in days.
  final pulumi.Input<String?>? term,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endDate': ?endDate,
      'isDefault': isDefault,
      'startDate': ?startDate,
      'term': ?term,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endDate: pulumi.decodeOptionalInput(map['endDate'], pulumi.decodeString),
      isDefault: pulumi.decodeInput(map['isDefault'], pulumi.decodeBool),
      startDate: pulumi.decodeOptionalInput(
        map['startDate'],
        pulumi.decodeString,
      ),
      term: pulumi.decodeOptionalInput(map['term'], pulumi.decodeString),
    );
  }
}
