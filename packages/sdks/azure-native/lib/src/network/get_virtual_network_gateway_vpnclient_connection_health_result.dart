// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_client_connection_health_detail_response.dart';

/// Result data returned by getVirtualNetworkGatewayVpnclientConnectionHealth.
class const GetVirtualNetworkGatewayVpnclientConnectionHealthResult({
  /// List of vpn client connection health.
  final List<VpnClientConnectionHealthDetailResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VpnClientConnectionHealthDetailResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          VpnClientConnectionHealthDetailResponse.fromMap,
        ),
      ),
    );
  }
}
