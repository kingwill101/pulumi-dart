// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_datastore_nfs_datastore.dart';

/// Result data returned by getDatastore.
class const GetDatastoreResult({
  final List<String>? clusters,
  final String? createTime,
  final String? deletionPolicy,
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? name,
  final List<GetDatastoreNfsDatastore>? nfsDatastores,
  final String? project,
  final String? state,
  final String? uid,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusters': ?clusters,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'nfsDatastores': ?switch (nfsDatastores) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDatastoreNfsDatastore,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'state': ?state,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusters: pulumi.decodeOptional(
        map['clusters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nfsDatastores: pulumi.decodeOptional(
        map['nfsDatastores'],
        (value) =>
            pulumi.decodeObjectList(value, GetDatastoreNfsDatastore.fromMap),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
