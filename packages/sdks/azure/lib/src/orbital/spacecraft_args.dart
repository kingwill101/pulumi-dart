// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spacecraft_link.dart';

/// {@template pulumi_orbital_spacecraft_spacecraft_args_doc}
/// The set of arguments for Spacecraft.
/// {@endtemplate}
/// {@macro pulumi_orbital_spacecraft_spacecraft_args_doc}
class const SpacecraftArgs({
  /// A `links` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<List<SpacecraftLink>> links,

  /// The location where the Spacecraft exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Spacecraft. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// NORAD ID of the Spacecraft.
  required final pulumi.Input<String> noradId,

  /// The name of the Resource Group where the Spacecraft exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Title of the two line elements (TLE).
  required final pulumi.Input<String> titleLine,

  /// A list of the two line elements (TLE), the first string being the first of the TLE, the second string being the second line of the TLE. Changing this forces a new resource to be created.
  required final pulumi.Input<List<String>> twoLineElements,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'links':
          pulumi.Input.mapInputValue<
            List<SpacecraftLink>,
            List<Map<String, dynamic>>
          >(
            links,
            (value) =>
                pulumi.Input.encodeList<SpacecraftLink, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'name': ?name,
      'noradId': noradId,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'titleLine': titleLine,
      'twoLineElements': twoLineElements,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      links: pulumi.decodeInput(
        map['links'],
        (value) => pulumi.decodeObjectList(value, SpacecraftLink.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      noradId: pulumi.decodeInput(map['noradId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      titleLine: pulumi.decodeInput(map['titleLine'], pulumi.decodeString),
      twoLineElements: pulumi.decodeInput(
        map['twoLineElements'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
