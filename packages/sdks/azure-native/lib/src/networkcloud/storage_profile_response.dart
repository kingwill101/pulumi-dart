// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_disk_response.dart';

class const StorageProfileResponse({
  /// The disk to use with this virtual machine.
  required final pulumi.Input<OsDiskResponse> osDisk,

  /// The resource IDs of volumes that are requested to be attached to the virtual machine.
  final pulumi.Input<List<String>?>? volumeAttachments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'osDisk':
          pulumi.Input.mapInputValue<OsDiskResponse, Map<String, dynamic>>(
            osDisk,
            (value) => value.toMap(),
          ),
      'volumeAttachments': ?volumeAttachments,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osDisk: pulumi.decodeObjectInput(map['osDisk'], OsDiskResponse.fromMap),
      volumeAttachments: pulumi.decodeOptionalInput(
        map['volumeAttachments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
