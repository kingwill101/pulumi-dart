// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_firestore_admin_v1beta1_index_field_response.dart';

/// Result data returned by getIndex.
class const GetIndexFirestoreV1beta1Result({
  /// The collection ID to which this index applies. Required.
  final String? collectionId,

  /// The fields to index.
  final List<GoogleFirestoreAdminV1beta1IndexFieldResponse>? fields,

  /// The resource name of the index. Output only.
  final String? name,

  /// The state of the index. Output only.
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionId': ?collectionId,
      'fields': ?switch (fields) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleFirestoreAdminV1beta1IndexFieldResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionId: pulumi.decodeOptional(
        map['collectionId'],
        pulumi.decodeString,
      ),
      fields: pulumi.decodeOptional(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleFirestoreAdminV1beta1IndexFieldResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
