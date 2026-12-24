// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_properties_hci.dart';

class const VirtualNetworkPropertiesInfraVnetProfile({
  /// Infrastructure network profile for HCI platform
  final pulumi.Input<VirtualNetworkPropertiesHci?>? hci,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hci':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkPropertiesHci,
            Map<String, dynamic>
          >(hci, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hci: pulumi.decodeOptionalObjectInput(
        map['hci'],
        VirtualNetworkPropertiesHci.fromMap,
      ),
    );
  }
}
