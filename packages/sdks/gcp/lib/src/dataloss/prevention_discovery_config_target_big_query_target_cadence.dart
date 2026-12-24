// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_target_big_query_target_cadence_inspect_template_modified_cadence.dart';
import 'prevention_discovery_config_target_big_query_target_cadence_schema_modified_cadence.dart';
import 'prevention_discovery_config_target_big_query_target_cadence_table_modified_cadence.dart';

class const PreventionDiscoveryConfigTargetBigQueryTargetCadence({
  /// Governs when to update data profiles when the inspection rules defined by the `InspectTemplate` change. If not set, changing the template will not cause a data profile to update.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDiscoveryConfigTargetBigQueryTargetCadenceInspectTemplateModifiedCadence?
  >?
  inspectTemplateModifiedCadence,

  /// Frequency at which profiles should be updated, regardless of whether the underlying resource has changed. Defaults to never.
  /// Possible values are: `UPDATE_FREQUENCY_NEVER`, `UPDATE_FREQUENCY_DAILY`, `UPDATE_FREQUENCY_MONTHLY`.
  final pulumi.Input<String?>? refreshFrequency,

  /// Governs when to update data profiles when a schema is modified
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDiscoveryConfigTargetBigQueryTargetCadenceSchemaModifiedCadence?
  >?
  schemaModifiedCadence,

  /// Governs when to update profile when a table is modified.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDiscoveryConfigTargetBigQueryTargetCadenceTableModifiedCadence?
  >?
  tableModifiedCadence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inspectTemplateModifiedCadence':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigTargetBigQueryTargetCadenceInspectTemplateModifiedCadence,
            Map<String, dynamic>
          >(inspectTemplateModifiedCadence, (value) => value.toMap()),
      'refreshFrequency': ?refreshFrequency,
      'schemaModifiedCadence':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigTargetBigQueryTargetCadenceSchemaModifiedCadence,
            Map<String, dynamic>
          >(schemaModifiedCadence, (value) => value.toMap()),
      'tableModifiedCadence':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigTargetBigQueryTargetCadenceTableModifiedCadence,
            Map<String, dynamic>
          >(tableModifiedCadence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inspectTemplateModifiedCadence: pulumi.decodeOptionalObjectInput(
        map['inspectTemplateModifiedCadence'],
        PreventionDiscoveryConfigTargetBigQueryTargetCadenceInspectTemplateModifiedCadence
            .fromMap,
      ),
      refreshFrequency: pulumi.decodeOptionalInput(
        map['refreshFrequency'],
        pulumi.decodeString,
      ),
      schemaModifiedCadence: pulumi.decodeOptionalObjectInput(
        map['schemaModifiedCadence'],
        PreventionDiscoveryConfigTargetBigQueryTargetCadenceSchemaModifiedCadence
            .fromMap,
      ),
      tableModifiedCadence: pulumi.decodeOptionalObjectInput(
        map['tableModifiedCadence'],
        PreventionDiscoveryConfigTargetBigQueryTargetCadenceTableModifiedCadence
            .fromMap,
      ),
    );
  }
}
