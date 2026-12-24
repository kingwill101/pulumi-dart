// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_group_sap_hana_volume.dart';

/// {@template pulumi_netapp_volume_group_sap_hana_volume_group_sap_hana_args_doc}
/// The set of arguments for VolumeGroupSapHana.
/// {@endtemplate}
/// {@macro pulumi_netapp_volume_group_sap_hana_volume_group_sap_hana_args_doc}
class const VolumeGroupSapHanaArgs({
  /// Name of the account where the application volume group belong to. Changing this forces a new Application Volume Group to be created and data will be lost.
  required final pulumi.Input<String> accountName,

  /// The SAP System ID, maximum 3 characters, e.g. `SH9`. Changing this forces a new Application Volume Group to be created and data will be lost.
  required final pulumi.Input<String> applicationIdentifier,

  /// Volume group description. Changing this forces a new Application Volume Group to be created and data will be lost.
  required final pulumi.Input<String> groupDescription,

  /// The Azure Region where the Application Volume Group should exist. Changing this forces a new Application Volume Group to be created and data will be lost.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Application Volume Group. Changing this forces a new Application Volume Group to be created and data will be lost.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Application Volume Group should exist. Changing this forces a new Application Volume Group to be created and data will be lost.
  required final pulumi.Input<String> resourceGroupName,

  /// One or more `volume` blocks as defined below.
  required final pulumi.Input<List<VolumeGroupSapHanaVolume>> volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'applicationIdentifier': applicationIdentifier,
      'groupDescription': groupDescription,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'volumes':
          pulumi.Input.mapInputValue<
            List<VolumeGroupSapHanaVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeGroupSapHanaVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      applicationIdentifier: pulumi.decodeInput(
        map['applicationIdentifier'],
        pulumi.decodeString,
      ),
      groupDescription: pulumi.decodeInput(
        map['groupDescription'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      volumes: pulumi.decodeInput(
        map['volumes'],
        (value) =>
            pulumi.decodeObjectList(value, VolumeGroupSapHanaVolume.fromMap),
      ),
    );
  }
}
