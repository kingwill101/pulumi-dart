// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_job_trigger_inspect_job_storage_config_hybrid_options_table_options.dart';

class const PreventionJobTriggerInspectJobStorageConfigHybridOptions({
  /// A short description of where the data is coming from. Will be stored once in the job. 256 max length.
  final pulumi.Input<String?>? description,

  /// To organize findings, these labels will be added to each finding.
  /// Label keys must be between 1 and 63 characters long and must conform to the following regular expression: `a-z?`.
  /// Label values must be between 0 and 63 characters long and must conform to the regular expression `(a-z?)?`.
  /// No more than 10 labels can be associated with a given finding.
  /// Examples:
  /// * `"environment" : "production"`
  /// * `"pipeline" : "etl"`
  final pulumi.Input<Map<String, String>?>? labels,

  /// These are labels that each inspection request must include within their 'finding_labels' map. Request
  /// may contain others, but any missing one of these will be rejected.
  /// Label keys must be between 1 and 63 characters long and must conform to the following regular expression: `a-z?`.
  /// No more than 10 keys can be required.
  final pulumi.Input<List<String>?>? requiredFindingLabelKeys,

  /// If the container is a table, additional information to make findings meaningful such as the columns that are primary keys.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionJobTriggerInspectJobStorageConfigHybridOptionsTableOptions?
  >?
  tableOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'labels': ?labels,
      'requiredFindingLabelKeys': ?requiredFindingLabelKeys,
      'tableOptions':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionJobTriggerInspectJobStorageConfigHybridOptionsTableOptions,
            Map<String, dynamic>
          >(tableOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      requiredFindingLabelKeys: pulumi.decodeOptionalInput(
        map['requiredFindingLabelKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tableOptions: pulumi.decodeOptionalObjectInput(
        map['tableOptions'],
        PreventionJobTriggerInspectJobStorageConfigHybridOptionsTableOptions
            .fromMap,
      ),
    );
  }
}
