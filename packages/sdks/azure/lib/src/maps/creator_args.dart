// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_maps_creator_creator_args_doc}
/// The set of arguments for Creator.
/// {@endtemplate}
/// {@macro pulumi_maps_creator_creator_args_doc}
class const CreatorArgs({
  /// The Azure Region where the Azure Maps Creator should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The ID of the Azure Maps Creator. Changing this forces a new resource to be created.
  required final pulumi.Input<String> mapsAccountId,

  /// The name of the Azure Maps Creator. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The storage units to be allocated. Integer values from 1 to 100, inclusive.
  required final pulumi.Input<int> storageUnits,

  /// A mapping of tags which should be assigned to the Azure Maps Creator.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'mapsAccountId': mapsAccountId,
      'name': ?name,
      'storageUnits': storageUnits,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mapsAccountId: pulumi.decodeInput(
        map['mapsAccountId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageUnits: pulumi.decodeInput(map['storageUnits'], pulumi.decodeInt),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
