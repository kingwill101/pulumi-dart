// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'findings_filter_finding_criteria_criterion.dart';

class const FindingsFilterFindingCriteria({
  /// Condition that specifies the property, operator, and one or more values to use to filter the results. See `criterion` Block for details.
  final pulumi.Input<List<FindingsFilterFindingCriteriaCriterion>?>? criterions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'criterions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FindingsFilterFindingCriteriaCriterion>,
            List<Map<String, dynamic>>
          >(
            criterions,
            (value) =>
                pulumi.Input.encodeList<
                  FindingsFilterFindingCriteriaCriterion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      criterions: pulumi.decodeOptionalInput(
        map['criterions'],
        (value) => pulumi.decodeObjectList(
          value,
          FindingsFilterFindingCriteriaCriterion.fromMap,
        ),
      ),
    );
  }
}
