// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeviceDeviceProperty({
  /// The Data Box Edge/Gateway device local capacity in MB.
  final pulumi.Input<int?>? capacity,

  /// Type of compute roles configured.
  final pulumi.Input<List<String>?>? configuredRoleTypes,

  /// The Data Box Edge/Gateway device culture.
  final pulumi.Input<String?>? culture,

  /// The device software version number of the device (e.g. 1.2.18105.6).
  final pulumi.Input<String?>? hcsVersion,

  /// The Data Box Edge/Gateway device model.
  final pulumi.Input<String?>? model,

  /// The number of nodes in the cluster.
  final pulumi.Input<int?>? nodeCount,

  /// The Serial Number of Data Box Edge/Gateway device.
  final pulumi.Input<String?>? serialNumber,

  /// The Data Box Edge/Gateway device software version.
  final pulumi.Input<String?>? softwareVersion,

  /// The status of the Data Box Edge/Gateway device.
  final pulumi.Input<String?>? status,

  /// The Data Box Edge/Gateway device timezone.
  final pulumi.Input<String?>? timeZone,

  /// The type of the Data Box Edge/Gateway device.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'configuredRoleTypes': ?configuredRoleTypes,
      'culture': ?culture,
      'hcsVersion': ?hcsVersion,
      'model': ?model,
      'nodeCount': ?nodeCount,
      'serialNumber': ?serialNumber,
      'softwareVersion': ?softwareVersion,
      'status': ?status,
      'timeZone': ?timeZone,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      configuredRoleTypes: pulumi.decodeOptionalInput(
        map['configuredRoleTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      culture: pulumi.decodeOptionalInput(map['culture'], pulumi.decodeString),
      hcsVersion: pulumi.decodeOptionalInput(
        map['hcsVersion'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      softwareVersion: pulumi.decodeOptionalInput(
        map['softwareVersion'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
