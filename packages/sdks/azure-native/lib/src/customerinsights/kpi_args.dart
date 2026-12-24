// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'calculation_window_types.dart';
import 'entity_types.dart';
import 'kpi_alias.dart';
import 'kpi_extract.dart';
import 'kpi_functions.dart';
import 'kpi_thresholds.dart';

/// {@template pulumi_customerinsights_kpi_args_doc}
/// The set of arguments for Kpi.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_kpi_args_doc}
class const KpiArgs({
  /// The aliases.
  final pulumi.Input<List<KpiAlias>?>? aliases,

  /// The calculation window.
  required final pulumi.Input<CalculationWindowTypes> calculationWindow,

  /// Name of calculation window field.
  final pulumi.Input<String?>? calculationWindowFieldName,

  /// Localized description for the KPI.
  final pulumi.Input<Map<String, String>?>? description,

  /// Localized display name for the KPI.
  final pulumi.Input<Map<String, String>?>? displayName,

  /// The mapping entity type.
  required final pulumi.Input<EntityTypes> entityType,

  /// The mapping entity name.
  required final pulumi.Input<String> entityTypeName,

  /// The computation expression for the KPI.
  required final pulumi.Input<String> expression,

  /// The KPI extracts.
  final pulumi.Input<List<KpiExtract>?>? extracts,

  /// The filter expression for the KPI.
  final pulumi.Input<String?>? filter,

  /// The computation function for the KPI.
  required final pulumi.Input<KpiFunctions> function,

  /// the group by properties for the KPI.
  final pulumi.Input<List<String>?>? groupBy,

  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// The name of the KPI.
  final pulumi.Input<String?>? kpiName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The KPI thresholds.
  final pulumi.Input<KpiThresholds?>? thresHolds,

  /// The unit of measurement for the KPI.
  final pulumi.Input<String?>? unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliases':
          ?pulumi.Input.mapOptionalInputValue<
            List<KpiAlias>,
            List<Map<String, dynamic>>
          >(
            aliases,
            (value) => pulumi.Input.encodeList<KpiAlias, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'calculationWindow':
          pulumi.Input.mapInputValue<CalculationWindowTypes, String>(
            calculationWindow,
            (value) => value.wireValue,
          ),
      'calculationWindowFieldName': ?calculationWindowFieldName,
      'description': ?description,
      'displayName': ?displayName,
      'entityType': pulumi.Input.mapInputValue<EntityTypes, String>(
        entityType,
        (value) => value.wireValue,
      ),
      'entityTypeName': entityTypeName,
      'expression': expression,
      'extracts':
          ?pulumi.Input.mapOptionalInputValue<
            List<KpiExtract>,
            List<Map<String, dynamic>>
          >(
            extracts,
            (value) =>
                pulumi.Input.encodeList<KpiExtract, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'filter': ?filter,
      'function': pulumi.Input.mapInputValue<KpiFunctions, String>(
        function,
        (value) => value.wireValue,
      ),
      'groupBy': ?groupBy,
      'hubName': hubName,
      'kpiName': ?kpiName,
      'resourceGroupName': resourceGroupName,
      'thresHolds':
          ?pulumi.Input.mapOptionalInputValue<
            KpiThresholds,
            Map<String, dynamic>
          >(thresHolds, (value) => value.toMap()),
      'unit': ?unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliases: pulumi.decodeOptionalInput(
        map['aliases'],
        (value) => pulumi.decodeObjectList(value, KpiAlias.fromMap),
      ),
      calculationWindow: pulumi.decodeEnumInput(
        map['calculationWindow'],
        CalculationWindowTypes.fromValue,
      ),
      calculationWindowFieldName: pulumi.decodeOptionalInput(
        map['calculationWindowFieldName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      entityType: pulumi.decodeEnumInput(
        map['entityType'],
        EntityTypes.fromValue,
      ),
      entityTypeName: pulumi.decodeInput(
        map['entityTypeName'],
        pulumi.decodeString,
      ),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      extracts: pulumi.decodeOptionalInput(
        map['extracts'],
        (value) => pulumi.decodeObjectList(value, KpiExtract.fromMap),
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      function: pulumi.decodeEnumInput(map['function'], KpiFunctions.fromValue),
      groupBy: pulumi.decodeOptionalInput(
        map['groupBy'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      kpiName: pulumi.decodeOptionalInput(map['kpiName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      thresHolds: pulumi.decodeOptionalObjectInput(
        map['thresHolds'],
        KpiThresholds.fromMap,
      ),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
    );
  }
}
