// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IotHubDpsLinkedHub({
  /// The weight applied to the IoT Hub. Defaults to `1`.
  final pulumi.Input<int?>? allocationWeight,

  /// Determines whether to apply allocation policies to the IoT Hub. Defaults to `true`.
  final pulumi.Input<bool?>? applyAllocationPolicy,

  /// The connection string to connect to the IoT Hub.
  required final pulumi.Input<String> connectionString,

  /// The IoT Hub hostname.
  final pulumi.Input<String?>? hostname,

  /// The location of the IoT hub.
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationWeight': ?allocationWeight,
      'applyAllocationPolicy': ?applyAllocationPolicy,
      'connectionString': connectionString,
      'hostname': ?hostname,
      'location': location,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationWeight: pulumi.decodeOptionalInput(
        map['allocationWeight'],
        pulumi.decodeInt,
      ),
      applyAllocationPolicy: pulumi.decodeOptionalInput(
        map['applyAllocationPolicy'],
        pulumi.decodeBool,
      ),
      connectionString: pulumi.decodeInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
