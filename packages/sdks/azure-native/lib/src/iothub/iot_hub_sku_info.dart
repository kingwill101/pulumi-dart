// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about the SKU of the IoT hub.
class const IotHubSkuInfo({
  /// The number of provisioned IoT Hub units. See: https://docs.microsoft.com/azure/azure-subscription-service-limits#iot-hub-limits.
  final pulumi.Input<double?>? capacity,

  /// The name of the SKU.
  required final pulumi.Input<dynamic> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'capacity': ?capacity, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(
        map['capacity'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeInput(map['name'], (value) => value),
    );
  }
}
