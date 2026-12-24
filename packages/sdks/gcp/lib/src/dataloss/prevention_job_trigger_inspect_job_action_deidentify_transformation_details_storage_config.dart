// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_job_trigger_inspect_job_action_deidentify_transformation_details_storage_config_table.dart';

class const PreventionJobTriggerInspectJobActionDeidentifyTransformationDetailsStorageConfig({
  /// The BigQuery table in which to store the output.
  /// Structure is documented below.
  required final pulumi.Input<
    PreventionJobTriggerInspectJobActionDeidentifyTransformationDetailsStorageConfigTable
  >
  table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'table':
          pulumi.Input.mapInputValue<
            PreventionJobTriggerInspectJobActionDeidentifyTransformationDetailsStorageConfigTable,
            Map<String, dynamic>
          >(table, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      table: pulumi.decodeObjectInput(
        map['table'],
        PreventionJobTriggerInspectJobActionDeidentifyTransformationDetailsStorageConfigTable
            .fromMap,
      ),
    );
  }
}
