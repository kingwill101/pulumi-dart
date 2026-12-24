// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_datastore_admin_v1_indexed_property_direction.dart';

/// A property of an index.
class const GoogleDatastoreAdminV1IndexedProperty({
  /// The indexed property's direction. Must not be DIRECTION_UNSPECIFIED.
  required final pulumi.Input<GoogleDatastoreAdminV1IndexedPropertyDirection>
  direction,

  /// The property name to index.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction':
          pulumi.Input.mapInputValue<
            GoogleDatastoreAdminV1IndexedPropertyDirection,
            String
          >(direction, (value) => value.wireValue),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeEnumInput(
        map['direction'],
        GoogleDatastoreAdminV1IndexedPropertyDirection.fromValue,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
