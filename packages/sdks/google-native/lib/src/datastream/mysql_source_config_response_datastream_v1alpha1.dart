// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_rdbms_response_datastream_v1alpha1.dart';

/// MySQL source configuration
class const MysqlSourceConfigResponseDatastreamV1alpha1({
  /// MySQL objects to retrieve from the source.
  required final pulumi.Input<MysqlRdbmsResponseDatastreamV1alpha1> allowlist,

  /// MySQL objects to exclude from the stream.
  required final pulumi.Input<MysqlRdbmsResponseDatastreamV1alpha1> rejectlist,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowlist':
          pulumi.Input.mapInputValue<
            MysqlRdbmsResponseDatastreamV1alpha1,
            Map<String, dynamic>
          >(allowlist, (value) => value.toMap()),
      'rejectlist':
          pulumi.Input.mapInputValue<
            MysqlRdbmsResponseDatastreamV1alpha1,
            Map<String, dynamic>
          >(rejectlist, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowlist: pulumi.decodeObjectInput(
        map['allowlist'],
        MysqlRdbmsResponseDatastreamV1alpha1.fromMap,
      ),
      rejectlist: pulumi.decodeObjectInput(
        map['rejectlist'],
        MysqlRdbmsResponseDatastreamV1alpha1.fromMap,
      ),
    );
  }
}
