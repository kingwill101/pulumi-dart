// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_max_recurrence_response.dart';

class const JobCollectionQuotaResponse({
  /// Gets or set the maximum job count.
  final pulumi.Input<int?>? maxJobCount,

  /// Gets or sets the maximum job occurrence.
  final pulumi.Input<int?>? maxJobOccurrence,

  /// Gets or set the maximum recurrence.
  final pulumi.Input<JobMaxRecurrenceResponse?>? maxRecurrence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxJobCount': ?maxJobCount,
      'maxJobOccurrence': ?maxJobOccurrence,
      'maxRecurrence':
          ?pulumi.Input.mapOptionalInputValue<
            JobMaxRecurrenceResponse,
            Map<String, dynamic>
          >(maxRecurrence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxJobCount: pulumi.decodeOptionalInput(
        map['maxJobCount'],
        pulumi.decodeInt,
      ),
      maxJobOccurrence: pulumi.decodeOptionalInput(
        map['maxJobOccurrence'],
        pulumi.decodeInt,
      ),
      maxRecurrence: pulumi.decodeOptionalObjectInput(
        map['maxRecurrence'],
        JobMaxRecurrenceResponse.fromMap,
      ),
    );
  }
}
