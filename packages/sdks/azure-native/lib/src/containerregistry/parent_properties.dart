// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sync_properties.dart';

/// The properties of the connected registry parent.
class const ParentProperties({
  /// The resource ID of the parent to which the connected registry will be associated.
  final pulumi.Input<String?>? id,

  /// The sync properties of the connected registry with its parent.
  required final pulumi.Input<SyncProperties> syncProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'syncProperties':
          pulumi.Input.mapInputValue<SyncProperties, Map<String, dynamic>>(
            syncProperties,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      syncProperties: pulumi.decodeObjectInput(
        map['syncProperties'],
        SyncProperties.fromMap,
      ),
    );
  }
}
