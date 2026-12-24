// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_volume_group_sap_hana_volume.dart';

/// Result data returned by getVolumeGroupSapHana.
class const GetVolumeGroupSapHanaResult({
  final String? accountName,

  /// The application identifier.
  final String? applicationIdentifier,

  /// Volume group description.
  final String? groupDescription,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Application Volume Group exists.
  final String? location,

  /// The name of this volume.
  final String? name,
  final String? resourceGroupName,

  /// A `volume` block as defined below.
  final List<GetVolumeGroupSapHanaVolume>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'applicationIdentifier': ?applicationIdentifier,
      'groupDescription': ?groupDescription,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'volumes': ?switch (volumes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVolumeGroupSapHanaVolume,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptional(
        map['accountName'],
        pulumi.decodeString,
      ),
      applicationIdentifier: pulumi.decodeOptional(
        map['applicationIdentifier'],
        pulumi.decodeString,
      ),
      groupDescription: pulumi.decodeOptional(
        map['groupDescription'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      volumes: pulumi.decodeOptional(
        map['volumes'],
        (value) =>
            pulumi.decodeObjectList(value, GetVolumeGroupSapHanaVolume.fromMap),
      ),
    );
  }
}
