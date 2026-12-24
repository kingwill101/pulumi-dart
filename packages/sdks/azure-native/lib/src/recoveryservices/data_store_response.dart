// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The datastore details of the MT.
class const DataStoreResponse({
  /// The capacity of data store in GBs.
  final pulumi.Input<String?>? capacity,

  /// The free space of data store in GBs.
  final pulumi.Input<String?>? freeSpace,

  /// The symbolic name of data store.
  final pulumi.Input<String?>? symbolicName,

  /// The type of data store.
  final pulumi.Input<String?>? type,

  /// The uuid of data store.
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'freeSpace': ?freeSpace,
      'symbolicName': ?symbolicName,
      'type': ?type,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(
        map['capacity'],
        pulumi.decodeString,
      ),
      freeSpace: pulumi.decodeOptionalInput(
        map['freeSpace'],
        pulumi.decodeString,
      ),
      symbolicName: pulumi.decodeOptionalInput(
        map['symbolicName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
