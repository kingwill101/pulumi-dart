// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'criteria_for_job_response.dart';

/// Definition of CriteriaBlockForJob
class const CriteriaBlockForJobResponse({
  /// &lt;p&gt;An array of conditions, one for each condition that determines which buckets to include or exclude from the job. If you specify more than one condition, Amazon Macie uses AND logic to join the conditions.&lt;/p&gt;
  final pulumi.Input<List<CriteriaForJobResponse>?>? and,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'and':
          ?pulumi.Input.mapOptionalInputValue<
            List<CriteriaForJobResponse>,
            List<Map<String, dynamic>>
          >(
            and,
            (value) =>
                pulumi.Input.encodeList<
                  CriteriaForJobResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      and: pulumi.decodeOptionalInput(
        map['and'],
        (value) =>
            pulumi.decodeObjectList(value, CriteriaForJobResponse.fromMap),
      ),
    );
  }
}
