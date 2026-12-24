// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pipeline_sink_config_file_naming.dart';
import 'get_pipeline_sink_config_partitioning.dart';
import 'get_pipeline_sink_config_rolling_policy.dart';

class const GetPipelineSinkConfig({
  /// Cloudflare Account ID for the bucket
  required final pulumi.Input<String> accountId,

  /// R2 Bucket to write to
  ///
  /// The R2 Bucket that hosts this catalog
  required final pulumi.Input<String> bucket,

  /// Controls filename prefix/suffix and strategy.
  required final pulumi.Input<GetPipelineSinkConfigFileNaming> fileNaming,

  /// Jurisdiction this bucket is hosted in
  required final pulumi.Input<String> jurisdiction,

  /// Table namespace
  required final pulumi.Input<String> namespace,

  /// Data-layout partitioning for sinks.
  required final pulumi.Input<GetPipelineSinkConfigPartitioning> partitioning,

  /// Subpath within the bucket to write to
  required final pulumi.Input<String> path,

  /// Rolling policy for file sinks (when & why to close a file and open a new one).
  required final pulumi.Input<GetPipelineSinkConfigRollingPolicy> rollingPolicy,

  /// Table name
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'bucket': bucket,
      'fileNaming':
          pulumi.Input.mapInputValue<
            GetPipelineSinkConfigFileNaming,
            Map<String, dynamic>
          >(fileNaming, (value) => value.toMap()),
      'jurisdiction': jurisdiction,
      'namespace': namespace,
      'partitioning':
          pulumi.Input.mapInputValue<
            GetPipelineSinkConfigPartitioning,
            Map<String, dynamic>
          >(partitioning, (value) => value.toMap()),
      'path': path,
      'rollingPolicy':
          pulumi.Input.mapInputValue<
            GetPipelineSinkConfigRollingPolicy,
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
        GetPipelineSinkConfigFileNaming.fromMap,
      ),
      jurisdiction: pulumi.decodeInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      partitioning: pulumi.decodeObjectInput(
        map['partitioning'],
        GetPipelineSinkConfigPartitioning.fromMap,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      rollingPolicy: pulumi.decodeObjectInput(
        map['rollingPolicy'],
        GetPipelineSinkConfigRollingPolicy.fromMap,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
