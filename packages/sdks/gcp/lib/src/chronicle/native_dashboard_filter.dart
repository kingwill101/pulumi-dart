// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'native_dashboard_filter_filter_operator_and_field_value.dart';

class const NativeDashboardFilter({
  /// The IDs of charts that this filter applies to.
  final pulumi.Input<List<String>?>? chartIds,

  /// The data source for the filter.
  /// Possible values:
  /// UDM, ENTITY, INGESTION_METRICS, RULE_DETECTIONS, RULESETS, GLOBAL,
  /// IOC_MATCHES, RULES, SOAR_CASES, SOAR_PLAYBOOKS, SOAR_CASE_HISTORY,
  /// DATA_TABLE, INVESTIGATION, INVESTIGATION_FEEDBACK
  final pulumi.Input<String?>? dataSource,

  /// The display name of the filter.
  final pulumi.Input<String?>? displayName,

  /// The UDM field path being filtered.
  final pulumi.Input<String?>? fieldPath,

  /// The specific operator and value set for the filter.
  /// Structure is documented below.
  final pulumi.Input<List<NativeDashboardFilterFilterOperatorAndFieldValue>?>?
  filterOperatorAndFieldValues,

  /// The unique ID of the filter.
  final pulumi.Input<String?>? id,

  /// Whether the filter is mandatory for the dashboard consumer.
  final pulumi.Input<bool?>? isMandatory,

  /// Whether the filter is a standard time range filter.
  final pulumi.Input<bool?>? isStandardTimeRangeFilter,

  /// Whether the standard time range filter is currently enabled.
  final pulumi.Input<bool?>? isStandardTimeRangeFilterEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chartIds': ?chartIds,
      'dataSource': ?dataSource,
      'displayName': ?displayName,
      'fieldPath': ?fieldPath,
      'filterOperatorAndFieldValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<NativeDashboardFilterFilterOperatorAndFieldValue>,
            List<Map<String, dynamic>>
          >(
            filterOperatorAndFieldValues,
            (value) =>
                pulumi.Input.encodeList<
                  NativeDashboardFilterFilterOperatorAndFieldValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'isMandatory': ?isMandatory,
      'isStandardTimeRangeFilter': ?isStandardTimeRangeFilter,
      'isStandardTimeRangeFilterEnabled': ?isStandardTimeRangeFilterEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chartIds: pulumi.decodeOptionalInput(
        map['chartIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataSource: pulumi.decodeOptionalInput(
        map['dataSource'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      fieldPath: pulumi.decodeOptionalInput(
        map['fieldPath'],
        pulumi.decodeString,
      ),
      filterOperatorAndFieldValues: pulumi.decodeOptionalInput(
        map['filterOperatorAndFieldValues'],
        (value) => pulumi.decodeObjectList(
          value,
          NativeDashboardFilterFilterOperatorAndFieldValue.fromMap,
        ),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isMandatory: pulumi.decodeOptionalInput(
        map['isMandatory'],
        pulumi.decodeBool,
      ),
      isStandardTimeRangeFilter: pulumi.decodeOptionalInput(
        map['isStandardTimeRangeFilter'],
        pulumi.decodeBool,
      ),
      isStandardTimeRangeFilterEnabled: pulumi.decodeOptionalInput(
        map['isStandardTimeRangeFilterEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
