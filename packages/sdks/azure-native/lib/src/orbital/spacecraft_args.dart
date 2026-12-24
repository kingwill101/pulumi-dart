// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spacecraft_link.dart';

/// {@template pulumi_orbital_spacecraft_args_doc}
/// The set of arguments for Spacecraft.
/// {@endtemplate}
/// {@macro pulumi_orbital_spacecraft_args_doc}
class const SpacecraftArgs({
  /// Immutable list of Spacecraft links.
  required final pulumi.Input<List<SpacecraftLink>> links,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// NORAD ID of the spacecraft.
  final pulumi.Input<String?>? noradId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Spacecraft ID.
  final pulumi.Input<String?>? spacecraftName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Title line of the two-line element set (TLE).
  required final pulumi.Input<String> titleLine,

  /// Line 1 of the two-line element set (TLE).
  required final pulumi.Input<String> tleLine1,

  /// Line 2 of the two-line element set (TLE).
  required final pulumi.Input<String> tleLine2,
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
      'noradId': ?noradId,
      'resourceGroupName': resourceGroupName,
      'spacecraftName': ?spacecraftName,
      'tags': ?tags,
      'titleLine': titleLine,
      'tleLine1': tleLine1,
      'tleLine2': tleLine2,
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
      noradId: pulumi.decodeOptionalInput(map['noradId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      spacecraftName: pulumi.decodeOptionalInput(
        map['spacecraftName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      titleLine: pulumi.decodeInput(map['titleLine'], pulumi.decodeString),
      tleLine1: pulumi.decodeInput(map['tleLine1'], pulumi.decodeString),
      tleLine2: pulumi.decodeInput(map['tleLine2'], pulumi.decodeString),
    );
  }
}
