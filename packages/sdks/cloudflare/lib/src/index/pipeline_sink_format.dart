// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineSinkFormat({
  /// For `type: json`: Specifies the compression applied to JSON sink output.
  /// Available values: "uncompressed", "gzip", "snappy", "zstd", "lz4".
  final pulumi.Input<String?>? compression,

  /// Available values: "number", "string", "bytes".
  final pulumi.Input<String?>? decimalEncoding,
  final pulumi.Input<int?>? rowGroupBytes,

  /// Available values: "rfc3339", "unixMillis".
  final pulumi.Input<String?>? timestampFormat,

  /// Available values: "json", "parquet".
  required final pulumi.Input<String> type,
  final pulumi.Input<bool?>? unstructured,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compression': ?compression,
      'decimalEncoding': ?decimalEncoding,
      'rowGroupBytes': ?rowGroupBytes,
      'timestampFormat': ?timestampFormat,
      'type': type,
      'unstructured': ?unstructured,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compression: pulumi.decodeOptionalInput(
        map['compression'],
        pulumi.decodeString,
      ),
      decimalEncoding: pulumi.decodeOptionalInput(
        map['decimalEncoding'],
        pulumi.decodeString,
      ),
      rowGroupBytes: pulumi.decodeOptionalInput(
        map['rowGroupBytes'],
        pulumi.decodeInt,
      ),
      timestampFormat: pulumi.decodeOptionalInput(
        map['timestampFormat'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      unstructured: pulumi.decodeOptionalInput(
        map['unstructured'],
        pulumi.decodeBool,
      ),
    );
  }
}
