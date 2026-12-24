// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'confluent_list_metadata_response.dart';
import 'environment_record_response.dart';

/// Result data returned by listAccessEnvironments.
class const ListAccessEnvironmentsResult({
  /// Environment list data
  final List<EnvironmentRecordResponse>? data,

  /// Type of response
  final String? kind,

  /// Metadata of the  environment list
  final ConfluentListMetadataResponse? metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': ?switch (data) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            EnvironmentRecordResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kind': ?kind,
      'metadata': ?metadata?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeOptional(
        map['data'],
        (value) =>
            pulumi.decodeObjectList(value, EnvironmentRecordResponse.fromMap),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        ConfluentListMetadataResponse.fromMap,
      ),
    );
  }
}
