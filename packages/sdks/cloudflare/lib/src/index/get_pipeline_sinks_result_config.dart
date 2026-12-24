// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pipeline_sinks_result_config_file_naming.dart';
import 'get_pipeline_sinks_result_config_partitioning.dart';
import 'get_pipeline_sinks_result_config_rolling_policy.dart';

class const GetPipelineSinksResultConfig({
  /// Cloudflare Account ID for the bucket
  required final pulumi.Input<String> accountId,

  /// R2 Bucket to write to
  ///
  /// The R2 Bucket that hosts this catalog
  required final pulumi.Input<String> bucket,

  /// Controls filename prefix/suffix and strategy.
  required final pulumi.Input<GetPipelineSinksResultConfigFileNaming>
  fileNaming,

  /// Jurisdiction this bucket is hosted in
  required final pulumi.Input<String> jurisdiction,

  /// Table namespace
  required final pulumi.Input<String> namespace,

  /// Data-layout partitioning for sinks.
  required final pulumi.Input<GetPipelineSinksResultConfigPartitioning>
  partitioning,

  /// Subpath within the bucket to write to
  required final pulumi.Input<String> path,

  /// Rolling policy for file sinks (when & why to close a file and open a new one).
  required final pulumi.Input<GetPipelineSinksResultConfigRollingPolicy>
  rollingPolicy,

  /// Table name
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'bucket': bucket,
      'fileNaming':
          pulumi.Input.mapInputValue<
            GetPipelineSinksResultConfigFileNaming,
            Map<String, dynamic>
          >(fileNaming, (value) => value.toMap()),
      'jurisdiction': jurisdiction,
      'namespace': namespace,
      'partitioning':
          pulumi.Input.mapInputValue<
            GetPipelineSinksResultConfigPartitioning,
            Map<String, dynamic>
          >(partitioning, (value) => value.toMap()),
      'path': path,
      'rollingPolicy':
          pulumi.Input.mapInputValue<
            GetPipelineSinksResultConfigRollingPolicy,
            Map<String, dynamic>
          >(rollingPolicy, (value) => value.toMap()),
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      fileNaming: pulumi.decodeObjectInput(
        map['fileNaming'],
        GetPipelineSinksResultConfigFileNaming.fromMap,
      ),
      jurisdiction: pulumi.decodeInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      partitioning: pulumi.decodeObjectInput(
        map['partitioning'],
        GetPipelineSinksResultConfigPartitioning.fromMap,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      rollingPolicy: pulumi.decodeObjectInput(
        map['rollingPolicy'],
        GetPipelineSinksResultConfigRollingPolicy.fromMap,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
