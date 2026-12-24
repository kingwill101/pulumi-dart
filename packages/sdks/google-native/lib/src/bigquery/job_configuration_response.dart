// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_configuration_extract_response.dart';
import 'job_configuration_load_response.dart';
import 'job_configuration_query_response.dart';
import 'job_configuration_table_copy_response.dart';

class const JobConfigurationResponse({
  /// [Pick one] Copies a table.
  required final pulumi.Input<JobConfigurationTableCopyResponse> copy,

  /// [Optional] If set, don't actually run this job. A valid query will return a mostly empty response with some processing statistics, while an invalid query will return the same error it would if it wasn't a dry run. Behavior of non-query jobs is undefined.
  required final pulumi.Input<bool> dryRun,

  /// [Pick one] Configures an extract job.
  required final pulumi.Input<JobConfigurationExtractResponse> extract,

  /// [Optional] Job timeout in milliseconds. If this time limit is exceeded, BigQuery may attempt to terminate the job.
  required final pulumi.Input<String> jobTimeoutMs,

  /// The type of the job. Can be QUERY, LOAD, EXTRACT, COPY or UNKNOWN.
  required final pulumi.Input<String> jobType,

  /// The labels associated with this job. You can use these to organize and group your jobs. Label keys and values can be no longer than 63 characters, can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. Label values are optional. Label keys must start with a letter and each label in the list must have a different key.
  required final pulumi.Input<Map<String, String>> labels,

  /// [Pick one] Configures a load job.
  required final pulumi.Input<JobConfigurationLoadResponse> load,

  /// [Pick one] Configures a query job.
  required final pulumi.Input<JobConfigurationQueryResponse> query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copy':
          pulumi.Input.mapInputValue<
            JobConfigurationTableCopyResponse,
            Map<String, dynamic>
          >(copy, (value) => value.toMap()),
      'dryRun': dryRun,
      'extract':
          pulumi.Input.mapInputValue<
            JobConfigurationExtractResponse,
            Map<String, dynamic>
          >(extract, (value) => value.toMap()),
      'jobTimeoutMs': jobTimeoutMs,
      'jobType': jobType,
      'labels': labels,
      'load':
          pulumi.Input.mapInputValue<
            JobConfigurationLoadResponse,
            Map<String, dynamic>
          >(load, (value) => value.toMap()),
      'query':
          pulumi.Input.mapInputValue<
            JobConfigurationQueryResponse,
            Map<String, dynamic>
          >(query, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copy: pulumi.decodeObjectInput(
        map['copy'],
        JobConfigurationTableCopyResponse.fromMap,
      ),
      dryRun: pulumi.decodeInput(map['dryRun'], pulumi.decodeBool),
      extract: pulumi.decodeObjectInput(
        map['extract'],
        JobConfigurationExtractResponse.fromMap,
      ),
      jobTimeoutMs: pulumi.decodeInput(
        map['jobTimeoutMs'],
        pulumi.decodeString,
      ),
      jobType: pulumi.decodeInput(map['jobType'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      load: pulumi.decodeObjectInput(
        map['load'],
        JobConfigurationLoadResponse.fromMap,
      ),
      query: pulumi.decodeObjectInput(
        map['query'],
        JobConfigurationQueryResponse.fromMap,
      ),
    );
  }
}
