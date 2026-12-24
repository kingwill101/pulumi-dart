// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_stores_data_store.dart';

/// Result data returned by getDataStores.
class const GetDataStoresResult({
  /// A list of all retrieved Discovery Engine data stores. Structure is defined below.
  final List<GetDataStoresDataStore>? dataStores,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStores': ?switch (dataStores) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDataStoresDataStore, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStores: pulumi.decodeOptional(
        map['dataStores'],
        (value) =>
            pulumi.decodeObjectList(value, GetDataStoresDataStore.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
