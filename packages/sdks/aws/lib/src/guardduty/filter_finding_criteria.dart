// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter_finding_criteria_criterion.dart';

class const FilterFindingCriteria({
  required final pulumi.Input<List<FilterFindingCriteriaCriterion>> criterions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'criterions':
          pulumi.Input.mapInputValue<
            List<FilterFindingCriteriaCriterion>,
            List<Map<String, dynamic>>
          >(
            criterions,
            (value) =>
                pulumi.Input.encodeList<
                  FilterFindingCriteriaCriterion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      criterions: pulumi.decodeInput(
        map['criterions'],
        (value) => pulumi.decodeObjectList(
          value,
          FilterFindingCriteriaCriterion.fromMap,
        ),
      ),
    );
  }
}
