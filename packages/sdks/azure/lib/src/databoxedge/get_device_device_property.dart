// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDeviceDeviceProperty({
  /// The Data Box Edge/Gateway device local capacity in MB.
  required final pulumi.Input<int> capacity,

  /// Type of compute roles configured.
  required final pulumi.Input<List<String>> configuredRoleTypes,

  /// The Data Box Edge/Gateway device culture.
  required final pulumi.Input<String> culture,

  /// The device software version number of the device (e.g. 1.2.18105.6).
  required final pulumi.Input<String> hcsVersion,

  /// The Data Box Edge/Gateway device model.
  required final pulumi.Input<String> model,

  /// The number of nodes in the cluster.
  required final pulumi.Input<int> nodeCount,

  /// The Serial Number of Data Box Edge/Gateway device.
  required final pulumi.Input<String> serialNumber,

  /// The Data Box Edge/Gateway device software version.
  required final pulumi.Input<String> softwareVersion,

  /// The status of the Data Box Edge/Gateway device.
  required final pulumi.Input<String> status,

  /// The Data Box Edge/Gateway device timezone.
  required final pulumi.Input<String> timeZone,

  /// The type of the Data Box Edge/Gateway device.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': capacity,
      'configuredRoleTypes': configuredRoleTypes,
      'culture': culture,
      'hcsVersion': hcsVersion,
      'model': model,
      'nodeCount': nodeCount,
      'serialNumber': serialNumber,
      'softwareVersion': softwareVersion,
      'status': status,
      'timeZone': timeZone,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeInput(map['capacity'], pulumi.decodeInt),
      configuredRoleTypes: pulumi.decodeInput(
        map['configuredRoleTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      culture: pulumi.decodeInput(map['culture'], pulumi.decodeString),
      hcsVersion: pulumi.decodeInput(map['hcsVersion'], pulumi.decodeString),
      model: pulumi.decodeInput(map['model'], pulumi.decodeString),
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeInt),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      softwareVersion: pulumi.decodeInput(
        map['softwareVersion'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
