// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_backend_service_dynamic_forwarding_forward_proxy.dart';
import 'region_backend_service_dynamic_forwarding_ip_port_selection.dart';

class const RegionBackendServiceDynamicForwarding({
  /// (Optional, Beta)
  /// Dynamic Forwarding Proxy configuration.
  /// Structure is documented below.
  final pulumi.Input<RegionBackendServiceDynamicForwardingForwardProxy?>?
  forwardProxy,

  /// (Optional, Beta)
  /// IP:PORT based dynamic forwarding configuration.
  /// Structure is documented below.
  final pulumi.Input<RegionBackendServiceDynamicForwardingIpPortSelection?>?
  ipPortSelection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forwardProxy':
          ?pulumi.Input.mapOptionalInputValue<
            RegionBackendServiceDynamicForwardingForwardProxy,
            Map<String, dynamic>
          >(forwardProxy, (value) => value.toMap()),
      'ipPortSelection':
          ?pulumi.Input.mapOptionalInputValue<
            RegionBackendServiceDynamicForwardingIpPortSelection,
            Map<String, dynamic>
          >(ipPortSelection, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forwardProxy: pulumi.decodeOptionalObjectInput(
        map['forwardProxy'],
        RegionBackendServiceDynamicForwardingForwardProxy.fromMap,
      ),
      ipPortSelection: pulumi.decodeOptionalObjectInput(
        map['ipPortSelection'],
        RegionBackendServiceDynamicForwardingIpPortSelection.fromMap,
      ),
    );
  }
}
