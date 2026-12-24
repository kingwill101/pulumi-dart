// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_item_response.dart';

/// Sftp write settings.
class const SftpWriteSettingsResponse({
  /// The type of copy behavior for copy sink.
  final pulumi.Input<dynamic>? copyBehavior,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// The maximum concurrent connection count for the source data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Specify the custom metadata to be added to sink data. Type: array of objects (or Expression with resultType array of objects).
  final pulumi.Input<List<MetadataItemResponse>?>? metadata,

  /// Specifies the timeout for writing each chunk to SFTP server. Default value: 01:00:00 (one hour). Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? operationTimeout,

  /// The write setting type.
  /// Expected value is 'SftpWriteSettings'.
  required final pulumi.Input<String> type,

  /// Upload to temporary file(s) and rename. Disable this option if your SFTP server doesn't support rename operation. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? useTempFileRename,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyBehavior': ?copyBehavior,
      'disableMetricsCollection': ?disableMetricsCollection,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetadataItemResponse>,
            List<Map<String, dynamic>>
          >(
            metadata,
            (value) =>
                pulumi.Input.encodeList<
                  MetadataItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operationTimeout': ?operationTimeout,
      'type': type,
      'useTempFileRename': ?useTempFileRename,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyBehavior: pulumi.decodeOptionalInput(
        map['copyBehavior'],
        (value) => value,
      ),
      disableMetricsCollection: pulumi.decodeOptionalInput(
        map['disableMetricsCollection'],
        (value) => value,
      ),
      maxConcurrentConnections: pulumi.decodeOptionalInput(
        map['maxConcurrentConnections'],
        (value) => value,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeObjectList(value, MetadataItemResponse.fromMap),
      ),
      operationTimeout: pulumi.decodeOptionalInput(
        map['operationTimeout'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      useTempFileRename: pulumi.decodeOptionalInput(
        map['useTempFileRename'],
        (value) => value,
      ),
    );
  }
}
