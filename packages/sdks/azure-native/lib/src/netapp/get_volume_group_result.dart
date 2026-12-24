// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_group_meta_data_response.dart';
import 'volume_group_volume_properties_response.dart';

/// Result data returned by getVolumeGroup.
class const GetVolumeGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Volume group details
  final VolumeGroupMetaDataResponse? groupMetaData,

  /// Resource Id
  final String? id,

  /// Resource location
  final String? location,

  /// Resource name
  final String? name,

  /// Azure lifecycle management
  final String? provisioningState,

  /// Resource type
  final String? type,

  /// List of volumes from group
  final List<VolumeGroupVolumePropertiesResponse>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'groupMetaData': ?groupMetaData?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'type': ?type,
      'volumes': ?switch (volumes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VolumeGroupVolumePropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      groupMetaData: pulumi.decodeNullableObject(
        map['groupMetaData'],
        VolumeGroupMetaDataResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      volumes: pulumi.decodeOptional(
        map['volumes'],
        (value) => pulumi.decodeObjectList(
          value,
          VolumeGroupVolumePropertiesResponse.fromMap,
        ),
      ),
    );
  }
}
