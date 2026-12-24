// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compensation_entry_response_jobs_v4.dart';
import 'compensation_range_response_jobs_v4.dart';

/// Job compensation details.
class const CompensationInfoResponseJobsV4({
  /// Annualized base compensation range. Computed as base compensation entry's CompensationEntry.amount times CompensationEntry.expected_units_per_year. See CompensationEntry for explanation on compensation annualization.
  required final pulumi.Input<CompensationRangeResponseJobsV4>
  annualizedBaseCompensationRange,

  /// Annualized total compensation range. Computed as all compensation entries' CompensationEntry.amount times CompensationEntry.expected_units_per_year. See CompensationEntry for explanation on compensation annualization.
  required final pulumi.Input<CompensationRangeResponseJobsV4>
  annualizedTotalCompensationRange,

  /// Job compensation information. At most one entry can be of type CompensationInfo.CompensationType.BASE, which is referred as **base compensation entry** for the job.
  required final pulumi.Input<List<CompensationEntryResponseJobsV4>> entries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annualizedBaseCompensationRange':
          pulumi.Input.mapInputValue<
            CompensationRangeResponseJobsV4,
            Map<String, dynamic>
          >(annualizedBaseCompensationRange, (value) => value.toMap()),
      'annualizedTotalCompensationRange':
          pulumi.Input.mapInputValue<
            CompensationRangeResponseJobsV4,
            Map<String, dynamic>
          >(annualizedTotalCompensationRange, (value) => value.toMap()),
      'entries':
          pulumi.Input.mapInputValue<
            List<CompensationEntryResponseJobsV4>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  CompensationEntryResponseJobsV4,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annualizedBaseCompensationRange: pulumi.decodeObjectInput(
        map['annualizedBaseCompensationRange'],
        CompensationRangeResponseJobsV4.fromMap,
      ),
      annualizedTotalCompensationRange: pulumi.decodeObjectInput(
        map['annualizedTotalCompensationRange'],
        CompensationRangeResponseJobsV4.fromMap,
      ),
      entries: pulumi.decodeInput(
        map['entries'],
        (value) => pulumi.decodeObjectList(
          value,
          CompensationEntryResponseJobsV4.fromMap,
        ),
      ),
    );
  }
}
