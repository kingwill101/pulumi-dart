// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Creator resources.
class const CreatorState({
  /// The Azure Region where the Azure Maps Creator should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The ID of the Azure Maps Creator. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? mapsAccountId,

  /// The name of the Azure Maps Creator. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The storage units to be allocated. Integer values from 1 to 100, inclusive.
  final pulumi.Input<int?>? storageUnits,

  /// A mapping of tags which should be assigned to the Azure Maps Creator.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'mapsAccountId': ?mapsAccountId,
      'name': ?name,
      'storageUnits': ?storageUnits,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mapsAccountId: pulumi.decodeOptionalInput(
        map['mapsAccountId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageUnits: pulumi.decodeOptionalInput(
        map['storageUnits'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
