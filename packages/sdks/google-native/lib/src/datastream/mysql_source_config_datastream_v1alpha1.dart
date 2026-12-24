// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_rdbms_datastream_v1alpha1.dart';

/// MySQL source configuration
class const MysqlSourceConfigDatastreamV1alpha1({
  /// MySQL objects to retrieve from the source.
  final pulumi.Input<MysqlRdbmsDatastreamV1alpha1?>? allowlist,

  /// MySQL objects to exclude from the stream.
  final pulumi.Input<MysqlRdbmsDatastreamV1alpha1?>? rejectlist,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowlist':
          ?pulumi.Input.mapOptionalInputValue<
            MysqlRdbmsDatastreamV1alpha1,
            Map<String, dynamic>
          >(allowlist, (value) => value.toMap()),
      'rejectlist':
          ?pulumi.Input.mapOptionalInputValue<
            MysqlRdbmsDatastreamV1alpha1,
            Map<String, dynamic>
          >(rejectlist, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowlist: pulumi.decodeOptionalObjectInput(
        map['allowlist'],
        MysqlRdbmsDatastreamV1alpha1.fromMap,
      ),
      rejectlist: pulumi.decodeOptionalObjectInput(
        map['rejectlist'],
        MysqlRdbmsDatastreamV1alpha1.fromMap,
      ),
    );
  }
}
