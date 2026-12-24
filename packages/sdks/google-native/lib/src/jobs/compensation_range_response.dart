// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'money_response.dart';

/// Compensation range.
class const CompensationRangeResponse({
  /// Optional. The maximum amount of compensation. If left empty, the value is set to a maximal compensation value and the currency code is set to match the currency code of min_compensation.
  required final pulumi.Input<MoneyResponse> maxCompensation,

  /// Optional. The minimum amount of compensation. If left empty, the value is set to zero and the currency code is set to match the currency code of max_compensation.
  required final pulumi.Input<MoneyResponse> minCompensation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxCompensation':
          pulumi.Input.mapInputValue<MoneyResponse, Map<String, dynamic>>(
            maxCompensation,
            (value) => value.toMap(),
          ),
      'minCompensation':
          pulumi.Input.mapInputValue<MoneyResponse, Map<String, dynamic>>(
            minCompensation,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxCompensation: pulumi.decodeObjectInput(
        map['maxCompensation'],
        MoneyResponse.fromMap,
      ),
      minCompensation: pulumi.decodeObjectInput(
        map['minCompensation'],
        MoneyResponse.fromMap,
      ),
    );
  }
}
