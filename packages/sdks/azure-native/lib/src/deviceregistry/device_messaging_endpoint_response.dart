// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Device messaging endpoint model.
class const DeviceMessagingEndpointResponse({
  /// The endpoint address to connect to.
  required final pulumi.Input<String> address,

  /// Type of connection used for the messaging endpoint.
  final pulumi.Input<String?>? endpointType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'address': address, 'endpointType': ?endpointType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      endpointType: pulumi.decodeOptionalInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
    );
  }
}
