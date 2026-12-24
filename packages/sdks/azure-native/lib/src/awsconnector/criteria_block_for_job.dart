// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'criteria_for_job.dart';

/// Definition of CriteriaBlockForJob
class const CriteriaBlockForJob({
  /// &lt;p&gt;An array of conditions, one for each condition that determines which buckets to include or exclude from the job. If you specify more than one condition, Amazon Macie uses AND logic to join the conditions.&lt;/p&gt;
  final pulumi.Input<List<CriteriaForJob>?>? and,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'and':
          ?pulumi.Input.mapOptionalInputValue<
            List<CriteriaForJob>,
            List<Map<String, dynamic>>
          >(
            and,
            (value) =>
                pulumi.Input.encodeList<CriteriaForJob, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      and: pulumi.decodeOptionalInput(
        map['and'],
        (value) => pulumi.decodeObjectList(value, CriteriaForJob.fromMap),
      ),
    );
  }
}
