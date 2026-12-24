// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_datastore_admin_v1_indexed_property_response.dart';

/// Result data returned by getIndex.
class const GetIndexResult({
  /// The index's ancestor mode. Must not be ANCESTOR_MODE_UNSPECIFIED.
  final String? ancestor,

  /// The resource ID of the index.
  final String? indexId,

  /// The entity kind to which this index applies.
  final String? kind,

  /// Project ID.
  final String? project,

  /// An ordered sequence of property names and their index attributes. Requires: * A maximum of 100 properties.
  final List<GoogleDatastoreAdminV1IndexedPropertyResponse>? properties,

  /// The state of the index.
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ancestor': ?ancestor,
      'indexId': ?indexId,
      'kind': ?kind,
      'project': ?project,
      'properties': ?switch (properties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleDatastoreAdminV1IndexedPropertyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ancestor: pulumi.decodeOptional(map['ancestor'], pulumi.decodeString),
      indexId: pulumi.decodeOptional(map['indexId'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      properties: pulumi.decodeOptional(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleDatastoreAdminV1IndexedPropertyResponse.fromMap,
        ),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
