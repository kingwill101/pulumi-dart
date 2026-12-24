// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_rdbms_datastream_v1alpha1.dart';

/// Oracle data source configuration
class const OracleSourceConfigDatastreamV1alpha1({
  /// Oracle objects to include in the stream.
  final pulumi.Input<OracleRdbmsDatastreamV1alpha1?>? allowlist,

  /// Drop large object values.
  final pulumi.Input<Map<String, dynamic>?>? dropLargeObjects,

  /// Oracle objects to exclude from the stream.
  final pulumi.Input<OracleRdbmsDatastreamV1alpha1?>? rejectlist,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowlist':
          ?pulumi.Input.mapOptionalInputValue<
            OracleRdbmsDatastreamV1alpha1,
            Map<String, dynamic>
          >(allowlist, (value) => value.toMap()),
      'dropLargeObjects': ?dropLargeObjects,
      'rejectlist':
          ?pulumi.Input.mapOptionalInputValue<
            OracleRdbmsDatastreamV1alpha1,
            Map<String, dynamic>
          >(rejectlist, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowlist: pulumi.decodeOptionalObjectInput(
        map['allowlist'],
        OracleRdbmsDatastreamV1alpha1.fromMap,
      ),
      dropLargeObjects: pulumi.decodeOptionalInput(
        map['dropLargeObjects'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      rejectlist: pulumi.decodeOptionalObjectInput(
        map['rejectlist'],
        OracleRdbmsDatastreamV1alpha1.fromMap,
      ),
    );
  }
}
