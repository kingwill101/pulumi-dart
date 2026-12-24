// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kpi_alias_response.dart';
import 'kpi_extract_response.dart';
import 'kpi_group_by_metadata_response.dart';
import 'kpi_participant_profiles_metadata_response.dart';
import 'kpi_thresholds_response.dart';

/// Result data returned by getKpi.
class const GetKpiResult({
  /// The aliases.
  final List<KpiAliasResponse>? aliases,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The calculation window.
  final String? calculationWindow,

  /// Name of calculation window field.
  final String? calculationWindowFieldName,

  /// Localized description for the KPI.
  final Map<String, String>? description,

  /// Localized display name for the KPI.
  final Map<String, String>? displayName,

  /// The mapping entity type.
  final String? entityType,

  /// The mapping entity name.
  final String? entityTypeName,

  /// The computation expression for the KPI.
  final String? expression,

  /// The KPI extracts.
  final List<KpiExtractResponse>? extracts,

  /// The filter expression for the KPI.
  final String? filter,

  /// The computation function for the KPI.
  final String? function,

  /// the group by properties for the KPI.
  final List<String>? groupBy,

  /// The KPI GroupByMetadata.
  final List<KpiGroupByMetadataResponse>? groupByMetadata,

  /// Resource ID.
  final String? id,

  /// The KPI name.
  final String? kpiName,

  /// Resource name.
  final String? name,

  /// The participant profiles.
  final List<KpiParticipantProfilesMetadataResponse>?
  participantProfilesMetadata,

  /// Provisioning state.
  final String? provisioningState,

  /// The hub name.
  final String? tenantId,

  /// The KPI thresholds.
  final KpiThresholdsResponse? thresHolds,

  /// Resource type.
  final String? type,

  /// The unit of measurement for the KPI.
  final String? unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliases': ?switch (aliases) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<KpiAliasResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'azureApiVersion': ?azureApiVersion,
      'calculationWindow': ?calculationWindow,
      'calculationWindowFieldName': ?calculationWindowFieldName,
      'description': ?description,
      'displayName': ?displayName,
      'entityType': ?entityType,
      'entityTypeName': ?entityTypeName,
      'expression': ?expression,
      'extracts': ?switch (extracts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<KpiExtractResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'filter': ?filter,
      'function': ?function,
      'groupBy': ?groupBy,
      'groupByMetadata': ?switch (groupByMetadata) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            KpiGroupByMetadataResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'kpiName': ?kpiName,
      'name': ?name,
      'participantProfilesMetadata': ?switch (participantProfilesMetadata) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            KpiParticipantProfilesMetadataResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'tenantId': ?tenantId,
      'thresHolds': ?thresHolds?.toMap(),
      'type': ?type,
      'unit': ?unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliases: pulumi.decodeOptional(
        map['aliases'],
        (value) => pulumi.decodeObjectList(value, KpiAliasResponse.fromMap),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      calculationWindow: pulumi.decodeOptional(
        map['calculationWindow'],
        pulumi.decodeString,
      ),
      calculationWindowFieldName: pulumi.decodeOptional(
        map['calculationWindowFieldName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      entityType: pulumi.decodeOptional(map['entityType'], pulumi.decodeString),
      entityTypeName: pulumi.decodeOptional(
        map['entityTypeName'],
        pulumi.decodeString,
      ),
      expression: pulumi.decodeOptional(map['expression'], pulumi.decodeString),
      extracts: pulumi.decodeOptional(
        map['extracts'],
        (value) => pulumi.decodeObjectList(value, KpiExtractResponse.fromMap),
      ),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      function: pulumi.decodeOptional(map['function'], pulumi.decodeString),
      groupBy: pulumi.decodeOptional(
        map['groupBy'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      groupByMetadata: pulumi.decodeOptional(
        map['groupByMetadata'],
        (value) =>
            pulumi.decodeObjectList(value, KpiGroupByMetadataResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kpiName: pulumi.decodeOptional(map['kpiName'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      participantProfilesMetadata: pulumi.decodeOptional(
        map['participantProfilesMetadata'],
        (value) => pulumi.decodeObjectList(
          value,
          KpiParticipantProfilesMetadataResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      thresHolds: pulumi.decodeNullableObject(
        map['thresHolds'],
        KpiThresholdsResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      unit: pulumi.decodeOptional(map['unit'], pulumi.decodeString),
    );
  }
}
