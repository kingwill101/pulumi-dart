// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_images_image_data_disk.dart';
import 'get_images_image_os_disk.dart';

class const GetImagesImage({
  /// One or more `dataDisk` blocks as defined below.
  required final pulumi.Input<List<GetImagesImageDataDisk>> dataDisks,

  /// The supported Azure location where the Image exists.
  required final pulumi.Input<String> location,

  /// The name of the Image.
  required final pulumi.Input<String> name,

  /// An `osDisk` block as defined below.
  required final pulumi.Input<List<GetImagesImageOsDisk>> osDisks,

  /// A mapping of tags assigned to the Image.
  required final pulumi.Input<Map<String, String>> tags,

  /// Is zone resiliency enabled?
  required final pulumi.Input<bool> zoneResilient,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDisks':
          pulumi.Input.mapInputValue<
            List<GetImagesImageDataDisk>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<
                  GetImagesImageDataDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': location,
      'name': name,
      'osDisks':
          pulumi.Input.mapInputValue<
            List<GetImagesImageOsDisk>,
            List<Map<String, dynamic>>
          >(
            osDisks,
            (value) =>
                pulumi.Input.encodeList<
                  GetImagesImageOsDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': tags,
      'zoneResilient': zoneResilient,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDisks: pulumi.decodeInput(
        map['dataDisks'],
        (value) =>
            pulumi.decodeObjectList(value, GetImagesImageDataDisk.fromMap),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      osDisks: pulumi.decodeInput(
        map['osDisks'],
        (value) => pulumi.decodeObjectList(value, GetImagesImageOsDisk.fromMap),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zoneResilient: pulumi.decodeInput(
        map['zoneResilient'],
        pulumi.decodeBool,
      ),
    );
  }
}
