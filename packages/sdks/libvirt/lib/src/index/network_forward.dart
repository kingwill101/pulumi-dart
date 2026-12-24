// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_forward_address.dart';
import 'network_forward_driver.dart';
import 'network_forward_interface.dart';
import 'network_forward_nat.dart';
import 'network_forward_pf.dart';

class const NetworkForward({
  /// Defines the addresses to which traffic should be forwarded.
  final pulumi.Input<List<NetworkForwardAddress>?>? addresses,

  /// Sets the specific device for the forwarding configuration.
  final pulumi.Input<String?>? dev,

  /// Configures the driver used for the network forwarding.
  final pulumi.Input<NetworkForwardDriver?>? driver,

  /// Defines the interfaces to be used for forwarding.
  final pulumi.Input<List<NetworkForwardInterface>?>? interfaces,

  /// Indicates whether the forwarding configuration is managed by libvirt.
  final pulumi.Input<bool?>? managed,

  /// Configures the mode of operation for the network forwarding.
  final pulumi.Input<String?>? mode,

  /// Enables or disables NAT (Network Address Translation) for the forwarding configuration.
  final pulumi.Input<NetworkForwardNat?>? nat,

  /// Configures per-packet forwarding service, enabling a fine-tuned forwarding operation.
  final pulumi.Input<List<NetworkForwardPf>?>? pfs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkForwardAddress>,
            List<Map<String, dynamic>>
          >(
            addresses,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkForwardAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dev': ?dev,
      'driver':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkForwardDriver,
            Map<String, dynamic>
          >(driver, (value) => value.toMap()),
      'interfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkForwardInterface>,
            List<Map<String, dynamic>>
          >(
            interfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkForwardInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managed': ?managed,
      'mode': ?mode,
      'nat':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkForwardNat,
            Map<String, dynamic>
          >(nat, (value) => value.toMap()),
      'pfs':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkForwardPf>,
            List<Map<String, dynamic>>
          >(
            pfs,
            (value) =>
                pulumi.Input.encodeList<NetworkForwardPf, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addresses: pulumi.decodeOptionalInput(
        map['addresses'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkForwardAddress.fromMap),
      ),
      dev: pulumi.decodeOptionalInput(map['dev'], pulumi.decodeString),
      driver: pulumi.decodeOptionalObjectInput(
        map['driver'],
        NetworkForwardDriver.fromMap,
      ),
      interfaces: pulumi.decodeOptionalInput(
        map['interfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkForwardInterface.fromMap),
      ),
      managed: pulumi.decodeOptionalInput(map['managed'], pulumi.decodeBool),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      nat: pulumi.decodeOptionalObjectInput(
        map['nat'],
        NetworkForwardNat.fromMap,
      ),
      pfs: pulumi.decodeOptionalInput(
        map['pfs'],
        (value) => pulumi.decodeObjectList(value, NetworkForwardPf.fromMap),
      ),
    );
  }
}
