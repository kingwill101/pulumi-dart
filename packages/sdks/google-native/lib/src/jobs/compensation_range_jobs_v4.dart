// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'money_jobs_v4.dart';

/// Compensation range.
class const CompensationRangeJobsV4({
  /// The maximum amount of compensation. If left empty, the value is set to a maximal compensation value and the currency code is set to match the currency code of min_compensation.
  final pulumi.Input<MoneyJobsV4?>? maxCompensation,

  /// The minimum amount of compensation. If left empty, the value is set to zero and the currency code is set to match the currency code of max_compensation.
  final pulumi.Input<MoneyJobsV4?>? minCompensation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxCompensation':
          ?pulumi.Input.mapOptionalInputValue<
            MoneyJobsV4,
            Map<String, dynamic>
          >(maxCompensation, (value) => value.toMap()),
      'minCompensation':
          ?pulumi.Input.mapOptionalInputValue<
            MoneyJobsV4,
            Map<String, dynamic>
          >(minCompensation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxCompensation: pulumi.decodeOptionalObjectInput(
        map['maxCompensation'],
        MoneyJobsV4.fromMap,
      ),
      minCompensation: pulumi.decodeOptionalObjectInput(
        map['minCompensation'],
        MoneyJobsV4.fromMap,
      ),
    );
  }
}
