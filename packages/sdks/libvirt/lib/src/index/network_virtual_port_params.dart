// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_virtual_port_params_any.dart';
import 'network_virtual_port_params_mido_net.dart';
import 'network_virtual_port_params_open_vswitch.dart';
import 'network_virtual_port_params_vepa8021qbg.dart';
import 'network_virtual_port_params_vn_tag8011qbh.dart';

class const NetworkVirtualPortParams({
  /// Specifies any parameters applicable to the virtual port configuration.
  final pulumi.Input<NetworkVirtualPortParamsAny?>? any,

  /// Configures parameters for MidoNet-related virtual ports.
  final pulumi.Input<NetworkVirtualPortParamsMidoNet?>? midoNet,

  /// Defines parameters for Open vSwitch-related virtual ports.
  final pulumi.Input<NetworkVirtualPortParamsOpenVSwitch?>? openVSwitch,

  /// Configures parameters for VEPA 802.1Qbg-related virtual ports.
  final pulumi.Input<NetworkVirtualPortParamsVepa8021qbg?>? vepa8021qbg,

  /// Configures parameters for VNTag 8011QBH-related virtual ports.
  final pulumi.Input<NetworkVirtualPortParamsVnTag8011qbh?>? vnTag8011qbh,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'any':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkVirtualPortParamsAny,
            Map<String, dynamic>
          >(any, (value) => value.toMap()),
      'midoNet':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkVirtualPortParamsMidoNet,
            Map<String, dynamic>
          >(midoNet, (value) => value.toMap()),
      'openVSwitch':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkVirtualPortParamsOpenVSwitch,
            Map<String, dynamic>
          >(openVSwitch, (value) => value.toMap()),
      'vepa8021qbg':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkVirtualPortParamsVepa8021qbg,
            Map<String, dynamic>
          >(vepa8021qbg, (value) => value.toMap()),
      'vnTag8011qbh':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkVirtualPortParamsVnTag8011qbh,
            Map<String, dynamic>
          >(vnTag8011qbh, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      any: pulumi.decodeOptionalObjectInput(
        map['any'],
        NetworkVirtualPortParamsAny.fromMap,
      ),
      midoNet: pulumi.decodeOptionalObjectInput(
        map['midoNet'],
        NetworkVirtualPortParamsMidoNet.fromMap,
      ),
      openVSwitch: pulumi.decodeOptionalObjectInput(
        map['openVSwitch'],
        NetworkVirtualPortParamsOpenVSwitch.fromMap,
      ),
      vepa8021qbg: pulumi.decodeOptionalObjectInput(
        map['vepa8021qbg'],
        NetworkVirtualPortParamsVepa8021qbg.fromMap,
      ),
      vnTag8011qbh: pulumi.decodeOptionalObjectInput(
        map['vnTag8011qbh'],
        NetworkVirtualPortParamsVnTag8011qbh.fromMap,
      ),
    );
  }
}
