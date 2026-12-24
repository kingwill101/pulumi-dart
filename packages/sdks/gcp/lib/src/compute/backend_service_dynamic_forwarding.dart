// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_service_dynamic_forwarding_forward_proxy.dart';
import 'backend_service_dynamic_forwarding_ip_port_selection.dart';

class const BackendServiceDynamicForwarding({
  /// (Optional, Beta)
  /// Dynamic Forwarding Proxy configuration.
  /// Structure is documented below.
  final pulumi.Input<BackendServiceDynamicForwardingForwardProxy?>?
  forwardProxy,

  /// (Optional, Beta)
  /// IP:PORT based dynamic forwarding configuration.
  /// Structure is documented below.
  final pulumi.Input<BackendServiceDynamicForwardingIpPortSelection?>?
  ipPortSelection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forwardProxy':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceDynamicForwardingForwardProxy,
            Map<String, dynamic>
          >(forwardProxy, (value) => value.toMap()),
      'ipPortSelection':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceDynamicForwardingIpPortSelection,
            Map<String, dynamic>
          >(ipPortSelection, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forwardProxy: pulumi.decodeOptionalObjectInput(
        map['forwardProxy'],
        BackendServiceDynamicForwardingForwardProxy.fromMap,
      ),
      ipPortSelection: pulumi.decodeOptionalObjectInput(
        map['ipPortSelection'],
        BackendServiceDynamicForwardingIpPortSelection.fromMap,
      ),
    );
  }
}
