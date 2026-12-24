// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_device_managed_networks_list_result_config.dart';

class const GetZeroTrustDeviceManagedNetworksListResult({
  /// The configuration object containing information for the WARP client to detect the managed network.
  required final pulumi.Input<GetZeroTrustDeviceManagedNetworksListResultConfig>
  config,

  /// API UUID.
  required final pulumi.Input<String> id,

  /// The name of the device managed network. This name must be unique.
  required final pulumi.Input<String> name,

  /// API UUID.
  required final pulumi.Input<String> networkId,

  /// The type of device managed network.
  /// Available values: "tls".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            GetZeroTrustDeviceManagedNetworksListResultConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'id': id,
      'name': name,
      'networkId': networkId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        GetZeroTrustDeviceManagedNetworksListResultConfig.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkId: pulumi.decodeInput(map['networkId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
