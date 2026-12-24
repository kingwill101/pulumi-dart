// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compensation_range_response_jobs_v4.dart';
import 'money_response_jobs_v4.dart';

/// A compensation entry that represents one component of compensation, such as base pay, bonus, or other compensation type. Annualization: One compensation entry can be annualized if - it contains valid amount or range. - and its expected_units_per_year is set or can be derived. Its annualized range is determined as (amount or range) times expected_units_per_year.
class const CompensationEntryResponseJobsV4({
  /// Compensation amount.
  required final pulumi.Input<MoneyResponseJobsV4> amount,

  /// Compensation description. For example, could indicate equity terms or provide additional context to an estimated bonus.
  required final pulumi.Input<String> description,

  /// Expected number of units paid each year. If not specified, when Job.employment_types is FULLTIME, a default value is inferred based on unit. Default values: - HOURLY: 2080 - DAILY: 260 - WEEKLY: 52 - MONTHLY: 12 - ANNUAL: 1
  required final pulumi.Input<double> expectedUnitsPerYear,

  /// Compensation range.
  required final pulumi.Input<CompensationRangeResponseJobsV4> range,

  /// Compensation type. Default is CompensationType.COMPENSATION_TYPE_UNSPECIFIED.
  required final pulumi.Input<String> type,

  /// Frequency of the specified amount. Default is CompensationUnit.COMPENSATION_UNIT_UNSPECIFIED.
  required final pulumi.Input<String> unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amount':
          pulumi.Input.mapInputValue<MoneyResponseJobsV4, Map<String, dynamic>>(
            amount,
            (value) => value.toMap(),
          ),
      'description': description,
      'expectedUnitsPerYear': expectedUnitsPerYear,
      'range':
          pulumi.Input.mapInputValue<
            CompensationRangeResponseJobsV4,
            Map<String, dynamic>
          >(range, (value) => value.toMap()),
      'type': type,
      'unit': unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeObjectInput(
        map['amount'],
        MoneyResponseJobsV4.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      expectedUnitsPerYear: pulumi.decodeInput(
        map['expectedUnitsPerYear'],
        pulumi.decodeNumber,
      ),
      range: pulumi.decodeObjectInput(
        map['range'],
        CompensationRangeResponseJobsV4.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
    );
  }
}
