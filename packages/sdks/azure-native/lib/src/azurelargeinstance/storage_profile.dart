// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk.dart';

/// Specifies the storage settings for the Azure Large Instance disks.
class const StorageProfile({
  /// IP Address to connect to storage.
  final pulumi.Input<String?>? nfsIpAddress,

  /// Specifies information about the operating system disk used by Azure Large
  /// Instance.
  final pulumi.Input<List<Disk>?>? osDisks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nfsIpAddress': ?nfsIpAddress,
      'osDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<Disk>,
            List<Map<String, dynamic>>
          >(
            osDisks,
            (value) => pulumi.Input.encodeList<Disk, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nfsIpAddress: pulumi.decodeOptionalInput(
        map['nfsIpAddress'],
        pulumi.decodeString,
      ),
      osDisks: pulumi.decodeOptionalInput(
        map['osDisks'],
        (value) => pulumi.decodeObjectList(value, Disk.fromMap),
      ),
    );
  }
}
