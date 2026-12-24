// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_connection_detail_cloud_router.dart';
import 'vpn_connection_detail_cloud_vpn.dart';

class const VpnConnectionDetail({
  /// (Output)
  /// The Cloud Router info.
  /// Structure is documented below.
  final pulumi.Input<List<VpnConnectionDetailCloudRouter>?>? cloudRouters,

  /// (Output)
  /// Each connection has multiple Cloud VPN gateways.
  /// Structure is documented below.
  final pulumi.Input<List<VpnConnectionDetailCloudVpn>?>? cloudVpns,

  /// (Output)
  /// The error message. This is only populated when state=ERROR.
  final pulumi.Input<String?>? error,

  /// (Output)
  /// The current connection state.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudRouters':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnConnectionDetailCloudRouter>,
            List<Map<String, dynamic>>
          >(
            cloudRouters,
            (value) =>
                pulumi.Input.encodeList<
                  VpnConnectionDetailCloudRouter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cloudVpns':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpnConnectionDetailCloudVpn>,
            List<Map<String, dynamic>>
          >(
            cloudVpns,
            (value) =>
                pulumi.Input.encodeList<
                  VpnConnectionDetailCloudVpn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'error': ?error,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRouters: pulumi.decodeOptionalInput(
        map['cloudRouters'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnConnectionDetailCloudRouter.fromMap,
        ),
      ),
      cloudVpns: pulumi.decodeOptionalInput(
        map['cloudVpns'],
        (value) =>
            pulumi.decodeObjectList(value, VpnConnectionDetailCloudVpn.fromMap),
      ),
      error: pulumi.decodeOptionalInput(map['error'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
