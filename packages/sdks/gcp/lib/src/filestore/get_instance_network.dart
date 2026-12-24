// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_network_psc_config.dart';

class const GetInstanceNetwork({
  /// The network connect mode of the Filestore instance.
  /// If not provided, the connect mode defaults to
  /// DIRECT_PEERING. Default value: "DIRECT_PEERING" Possible values: ["DIRECT_PEERING", "PRIVATE_SERVICE_ACCESS", "PRIVATE_SERVICE_CONNECT"]
  required final pulumi.Input<String> connectMode,

  /// A list of IPv4 or IPv6 addresses.
  required final pulumi.Input<List<String>> ipAddresses,

  /// IP versions for which the instance has
  /// IP addresses assigned. Possible values: ["ADDRESS_MODE_UNSPECIFIED", "MODE_IPV4", "MODE_IPV6"]
  required final pulumi.Input<List<String>> modes,

  /// The name of the GCE VPC network to which the
  /// instance is connected.
  required final pulumi.Input<String> network,

  /// Private Service Connect configuration.
  /// Should only be set when connectMode is PRIVATE_SERVICE_CONNECT.
  required final pulumi.Input<List<GetInstanceNetworkPscConfig>> pscConfigs,

  /// A /29 CIDR block that identifies the range of IP
  /// addresses reserved for this instance.
  required final pulumi.Input<String> reservedIpRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectMode': connectMode,
      'ipAddresses': ipAddresses,
      'modes': modes,
      'network': network,
      'pscConfigs':
          pulumi.Input.mapInputValue<
            List<GetInstanceNetworkPscConfig>,
            List<Map<String, dynamic>>
          >(
            pscConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceNetworkPscConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'reservedIpRange': reservedIpRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectMode: pulumi.decodeInput(map['connectMode'], pulumi.decodeString),
      ipAddresses: pulumi.decodeInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      modes: pulumi.decodeInput(
        map['modes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      pscConfigs: pulumi.decodeInput(
        map['pscConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceNetworkPscConfig.fromMap),
      ),
      reservedIpRange: pulumi.decodeInput(
        map['reservedIpRange'],
        pulumi.decodeString,
      ),
    );
  }
}
