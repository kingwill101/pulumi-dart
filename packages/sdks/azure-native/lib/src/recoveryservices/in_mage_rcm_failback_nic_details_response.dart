// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// InMageRcmFailback NIC details.
class const InMageRcmFailbackNicDetailsResponse({
  /// The adapter type.
  required final pulumi.Input<String> adapterType,

  /// The mac address.
  required final pulumi.Input<String> macAddress,

  /// The network name.
  required final pulumi.Input<String> networkName,

  /// The IP address.
  required final pulumi.Input<String> sourceIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adapterType': adapterType,
      'macAddress': macAddress,
      'networkName': networkName,
      'sourceIpAddress': sourceIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adapterType: pulumi.decodeInput(map['adapterType'], pulumi.decodeString),
      macAddress: pulumi.decodeInput(map['macAddress'], pulumi.decodeString),
      networkName: pulumi.decodeInput(map['networkName'], pulumi.decodeString),
      sourceIpAddress: pulumi.decodeInput(
        map['sourceIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
