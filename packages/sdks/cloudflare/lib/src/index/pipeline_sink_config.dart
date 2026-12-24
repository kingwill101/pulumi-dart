// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_sink_config_credentials.dart';
import 'pipeline_sink_config_file_naming.dart';
import 'pipeline_sink_config_partitioning.dart';
import 'pipeline_sink_config_rolling_policy.dart';

class const PipelineSinkConfig({
  /// Cloudflare Account ID for the bucket
  required final pulumi.Input<String> accountId,

  /// R2 Bucket to write to
  ///
  /// The R2 Bucket that hosts this catalog
  required final pulumi.Input<String> bucket,
  final pulumi.Input<PipelineSinkConfigCredentials?>? credentials,

  /// Controls filename prefix/suffix and strategy.
  final pulumi.Input<PipelineSinkConfigFileNaming?>? fileNaming,

  /// Jurisdiction this bucket is hosted in
  final pulumi.Input<String?>? jurisdiction,

  /// Table namespace
  final pulumi.Input<String?>? namespace,

  /// Data-layout partitioning for sinks.
  final pulumi.Input<PipelineSinkConfigPartitioning?>? partitioning,

  /// Subpath within the bucket to write to
  final pulumi.Input<String?>? path,

  /// Rolling policy for file sinks (when & why to close a file and open a new one).
  final pulumi.Input<PipelineSinkConfigRollingPolicy?>? rollingPolicy,

  /// Table name
  final pulumi.Input<String?>? tableName,

  /// Authentication token
  final pulumi.Input<String?>? token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'bucket': bucket,
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineSinkConfigCredentials,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'fileNaming':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineSinkConfigFileNaming,
            Map<String, dynamic>
          >(fileNaming, (value) => value.toMap()),
      'jurisdiction': ?jurisdiction,
      'namespace': ?namespace,
      'partitioning':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineSinkConfigPartitioning,
            Map<String, dynamic>
          >(partitioning, (value) => value.toMap()),
      'path': ?path,
      'rollingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineSinkConfigRollingPolicy,
            Map<String, dynamic>
          >(rollingPolicy, (value) => value.toMap()),
      'tableName': ?tableName,
      'token': ?token,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        PipelineSinkConfigCredentials.fromMap,
      ),
      fileNaming: pulumi.decodeOptionalObjectInput(
        map['fileNaming'],
        PipelineSinkConfigFileNaming.fromMap,
      ),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      partitioning: pulumi.decodeOptionalObjectInput(
        map['partitioning'],
        PipelineSinkConfigPartitioning.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      rollingPolicy: pulumi.decodeOptionalObjectInput(
        map['rollingPolicy'],
        PipelineSinkConfigRollingPolicy.fromMap,
      ),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
    );
  }
}
