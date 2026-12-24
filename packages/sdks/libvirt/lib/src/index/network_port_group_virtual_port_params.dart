// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_port_group_virtual_port_params_any.dart';
import 'network_port_group_virtual_port_params_mido_net.dart';
import 'network_port_group_virtual_port_params_open_vswitch.dart';
import 'network_port_group_virtual_port_params_vepa8021qbg.dart';
import 'network_port_group_virtual_port_params_vn_tag8011qbh.dart';

class const NetworkPortGroupVirtualPortParams({
  /// Specifies any parameters applicable to the virtual port configuration.
  final pulumi.Input<NetworkPortGroupVirtualPortParamsAny?>? any,

  /// Configures parameters for MidoNet-related virtual ports.
  final pulumi.Input<NetworkPortGroupVirtualPortParamsMidoNet?>? midoNet,

  /// Defines parameters for Open vSwitch-related virtual ports.
  final pulumi.Input<NetworkPortGroupVirtualPortParamsOpenVSwitch?>?
  openVSwitch,

  /// Configures parameters for VEPA 802.1Qbg-related virtual ports.
  final pulumi.Input<NetworkPortGroupVirtualPortParamsVepa8021qbg?>?
  vepa8021qbg,

  /// Configures parameters for VNTag 8011QBH-related virtual ports.
  final pulumi.Input<NetworkPortGroupVirtualPortParamsVnTag8011qbh?>?
  vnTag8011qbh,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'any':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPortGroupVirtualPortParamsAny,
            Map<String, dynamic>
          >(any, (value) => value.toMap()),
      'midoNet':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPortGroupVirtualPortParamsMidoNet,
            Map<String, dynamic>
          >(midoNet, (value) => value.toMap()),
      'openVSwitch':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPortGroupVirtualPortParamsOpenVSwitch,
            Map<String, dynamic>
          >(openVSwitch, (value) => value.toMap()),
      'vepa8021qbg':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPortGroupVirtualPortParamsVepa8021qbg,
            Map<String, dynamic>
          >(vepa8021qbg, (value) => value.toMap()),
      'vnTag8011qbh':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPortGroupVirtualPortParamsVnTag8011qbh,
            Map<String, dynamic>
          >(vnTag8011qbh, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      any: pulumi.decodeOptionalObjectInput(
        map['any'],
        NetworkPortGroupVirtualPortParamsAny.fromMap,
      ),
      midoNet: pulumi.decodeOptionalObjectInput(
        map['midoNet'],
        NetworkPortGroupVirtualPortParamsMidoNet.fromMap,
      ),
      openVSwitch: pulumi.decodeOptionalObjectInput(
        map['openVSwitch'],
        NetworkPortGroupVirtualPortParamsOpenVSwitch.fromMap,
      ),
      vepa8021qbg: pulumi.decodeOptionalObjectInput(
        map['vepa8021qbg'],
        NetworkPortGroupVirtualPortParamsVepa8021qbg.fromMap,
      ),
      vnTag8011qbh: pulumi.decodeOptionalObjectInput(
        map['vnTag8011qbh'],
        NetworkPortGroupVirtualPortParamsVnTag8011qbh.fromMap,
      ),
    );
  }
}
