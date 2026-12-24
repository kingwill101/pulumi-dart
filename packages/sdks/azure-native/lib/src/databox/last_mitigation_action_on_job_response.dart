// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Last Mitigation Action Performed On Job
class const LastMitigationActionOnJobResponse({
  /// Action performed date time
  final pulumi.Input<String?>? actionDateTimeInUtc,

  /// Resolution code provided by customer
  final pulumi.Input<String?>? customerResolution,

  /// Action performed by customer,
  /// possibility is that mitigation might happen by customer or service or by ops
  final pulumi.Input<bool?>? isPerformedByCustomer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionDateTimeInUtc': ?actionDateTimeInUtc,
      'customerResolution': ?customerResolution,
      'isPerformedByCustomer': ?isPerformedByCustomer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionDateTimeInUtc: pulumi.decodeOptionalInput(
        map['actionDateTimeInUtc'],
        pulumi.decodeString,
      ),
      customerResolution: pulumi.decodeOptionalInput(
        map['customerResolution'],
        pulumi.decodeString,
      ),
      isPerformedByCustomer: pulumi.decodeOptionalInput(
        map['isPerformedByCustomer'],
        pulumi.decodeBool,
      ),
    );
  }
}
