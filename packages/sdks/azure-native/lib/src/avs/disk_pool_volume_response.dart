// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An iSCSI volume from Microsoft.StoragePool provider
class DiskPoolVolumeResponse {
  /// Name of the LUN to be used for datastore
  final pulumi.Input<String> lunName;

  /// Mode that describes whether the LUN has to be mounted as a datastore or
  /// attached as a LUN
  final pulumi.Input<String?>? mountOption;

  /// Device path
  final pulumi.Input<String> path;

  /// Azure resource ID of the iSCSI target
  final pulumi.Input<String> targetId;

  /// Creates a new [DiskPoolVolumeResponse].
  /// [lunName] Name of the LUN to be used for datastore
  /// [mountOption] Mode that describes whether the LUN has to be mounted as a datastore or
  /// [path] Device path
  /// [targetId] Azure resource ID of the iSCSI target
  new({
    required this.lunName,
    pulumi.Input<String?>? mountOption,
    required this.path,
    required this.targetId,
  }) : mountOption = mountOption ?? pulumi.Input.fromValue('MOUNT');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lunName': lunName,
      'mountOption': ?mountOption,
      'path': path,
      'targetId': targetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lunName: pulumi.decodeInput(map['lunName'], pulumi.decodeString),
      mountOption: pulumi.decodeOptionalInput(
        map['mountOption'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      targetId: pulumi.decodeInput(map['targetId'], pulumi.decodeString),
    );
  }
}
