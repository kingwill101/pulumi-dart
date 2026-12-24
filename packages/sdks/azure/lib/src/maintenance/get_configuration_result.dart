// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_configuration_install_patch.dart';
import 'get_configuration_window.dart';

/// Result data returned by getConfiguration.
class const GetConfigurationResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The in guest user patch mode.
  final String? inGuestUserPatchMode,

  /// An `installPatches` block as defined below.
  final List<GetConfigurationInstallPatch>? installPatches,

  /// The Azure location where the resource exists.
  final String? location,
  final String? name,

  /// The properties assigned to the resource.
  final Map<String, String>? properties,
  final String? resourceGroupName,

  /// The scope of the Maintenance Configuration.
  final String? scope,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,

  /// The visibility of the Maintenance Configuration.
  final String? visibility,

  /// A `window` block as defined below.
  final List<GetConfigurationWindow>? windows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'inGuestUserPatchMode': ?inGuestUserPatchMode,
      'installPatches': ?switch (installPatches) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfigurationInstallPatch,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'properties': ?properties,
      'resourceGroupName': ?resourceGroupName,
      'scope': ?scope,
      'tags': ?tags,
      'visibility': ?visibility,
      'windows': ?switch (windows) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetConfigurationWindow, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inGuestUserPatchMode: pulumi.decodeOptional(
        map['inGuestUserPatchMode'],
        pulumi.decodeString,
      ),
      installPatches: pulumi.decodeOptional(
        map['installPatches'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationInstallPatch.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      visibility: pulumi.decodeOptional(map['visibility'], pulumi.decodeString),
      windows: pulumi.decodeOptional(
        map['windows'],
        (value) =>
            pulumi.decodeObjectList(value, GetConfigurationWindow.fromMap),
      ),
    );
  }
}
