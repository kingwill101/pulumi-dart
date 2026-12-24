// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_type_date_response_billingbudgets_v1beta1.dart';

/// All date times begin at 12 AM US and Canadian Pacific Time (UTC-8).
class const GoogleCloudBillingBudgetsV1beta1CustomPeriodResponse({
  /// Optional. The end date of the time period. Budgets with elapsed end date won't be processed. If unset, specifies to track all usage incurred since the start_date.
  required final pulumi.Input<GoogleTypeDateResponseBillingbudgetsV1beta1>
  endDate,

  /// The start date must be after January 1, 2017.
  required final pulumi.Input<GoogleTypeDateResponseBillingbudgetsV1beta1>
  startDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endDate':
          pulumi.Input.mapInputValue<
            GoogleTypeDateResponseBillingbudgetsV1beta1,
            Map<String, dynamic>
          >(endDate, (value) => value.toMap()),
      'startDate':
          pulumi.Input.mapInputValue<
            GoogleTypeDateResponseBillingbudgetsV1beta1,
            Map<String, dynamic>
          >(startDate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endDate: pulumi.decodeObjectInput(
        map['endDate'],
        GoogleTypeDateResponseBillingbudgetsV1beta1.fromMap,
      ),
      startDate: pulumi.decodeObjectInput(
        map['startDate'],
        GoogleTypeDateResponseBillingbudgetsV1beta1.fromMap,
      ),
    );
  }
}
