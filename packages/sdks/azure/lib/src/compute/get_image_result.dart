// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_image_data_disk.dart';
import 'get_image_os_disk.dart';

/// Result data returned by getImage.
class const GetImageResult({
  /// a collection of `dataDisk` blocks as defined below.
  final List<GetImageDataDisk>? dataDisks,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// the Azure Location where this Image exists.
  final String? location,

  /// the name of the Image.
  final String? name,
  final String? nameRegex,

  /// a `osDisk` block as defined below.
  final List<GetImageOsDisk>? osDisks,
  final String? resourceGroupName,
  final bool? sortDescending,

  /// a mapping of tags to assigned to the resource.
  final Map<String, String>? tags,

  /// is zone resiliency enabled?
  final bool? zoneResilient,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDisks': ?switch (dataDisks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetImageDataDisk, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'nameRegex': ?nameRegex,
      'osDisks': ?switch (osDisks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetImageOsDisk, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'resourceGroupName': ?resourceGroupName,
      'sortDescending': ?sortDescending,
      'tags': ?tags,
      'zoneResilient': ?zoneResilient,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDisks: pulumi.decodeOptional(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(value, GetImageDataDisk.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nameRegex: pulumi.decodeOptional(map['nameRegex'], pulumi.decodeString),
      osDisks: pulumi.decodeOptional(
        map['osDisks'],
        (value) => pulumi.decodeObjectList(value, GetImageOsDisk.fromMap),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sortDescending: pulumi.decodeOptional(
        map['sortDescending'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zoneResilient: pulumi.decodeOptional(
        map['zoneResilient'],
        pulumi.decodeBool,
      ),
    );
  }
}
