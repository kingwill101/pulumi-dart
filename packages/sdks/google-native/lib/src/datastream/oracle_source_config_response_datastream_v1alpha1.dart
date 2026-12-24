// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_rdbms_response_datastream_v1alpha1.dart';

/// Oracle data source configuration
class const OracleSourceConfigResponseDatastreamV1alpha1({
  /// Oracle objects to include in the stream.
  required final pulumi.Input<OracleRdbmsResponseDatastreamV1alpha1> allowlist,

  /// Drop large object values.
  required final pulumi.Input<Map<String, dynamic>> dropLargeObjects,

  /// Oracle objects to exclude from the stream.
  required final pulumi.Input<OracleRdbmsResponseDatastreamV1alpha1> rejectlist,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowlist':
          pulumi.Input.mapInputValue<
            OracleRdbmsResponseDatastreamV1alpha1,
            Map<String, dynamic>
          >(allowlist, (value) => value.toMap()),
      'dropLargeObjects': dropLargeObjects,
      'rejectlist':
          pulumi.Input.mapInputValue<
            OracleRdbmsResponseDatastreamV1alpha1,
            Map<String, dynamic>
          >(rejectlist, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowlist: pulumi.decodeObjectInput(
        map['allowlist'],
        OracleRdbmsResponseDatastreamV1alpha1.fromMap,
      ),
      dropLargeObjects: pulumi.decodeInput(
        map['dropLargeObjects'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      rejectlist: pulumi.decodeObjectInput(
        map['rejectlist'],
        OracleRdbmsResponseDatastreamV1alpha1.fromMap,
      ),
    );
  }
}
