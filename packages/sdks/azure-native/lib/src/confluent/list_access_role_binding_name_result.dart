// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'confluent_list_metadata_response.dart';

/// Result data returned by listAccessRoleBindingName.
class const ListAccessRoleBindingNameResult({
  /// List of role binding names
  final List<String>? data,

  /// Type of response
  final String? kind,

  /// Metadata of the list
  final ConfluentListMetadataResponse? metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': ?data,
      'kind': ?kind,
      'metadata': ?metadata?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeOptional(
        map['data'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        ConfluentListMetadataResponse.fromMap,
      ),
    );
  }
}
