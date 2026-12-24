// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_backend_service_dynamic_forwarding_forward_proxy.dart';
import 'get_region_backend_service_dynamic_forwarding_ip_port_selection.dart';

class const GetRegionBackendServiceDynamicForwarding({
  /// Dynamic Forwarding Proxy configuration.
  required final pulumi.Input<
    List<GetRegionBackendServiceDynamicForwardingForwardProxy>
  >
  forwardProxies,

  /// IP:PORT based dynamic forwarding configuration.
  required final pulumi.Input<
    List<GetRegionBackendServiceDynamicForwardingIpPortSelection>
  >
  ipPortSelections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forwardProxies':
          pulumi.Input.mapInputValue<
            List<GetRegionBackendServiceDynamicForwardingForwardProxy>,
            List<Map<String, dynamic>>
          >(
            forwardProxies,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionBackendServiceDynamicForwardingForwardProxy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipPortSelections':
          pulumi.Input.mapInputValue<
            List<GetRegionBackendServiceDynamicForwardingIpPortSelection>,
            List<Map<String, dynamic>>
          >(
            ipPortSelections,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionBackendServiceDynamicForwardingIpPortSelection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forwardProxies: pulumi.decodeInput(
        map['forwardProxies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionBackendServiceDynamicForwardingForwardProxy.fromMap,
        ),
      ),
      ipPortSelections: pulumi.decodeInput(
        map['ipPortSelections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionBackendServiceDynamicForwardingIpPortSelection.fromMap,
        ),
      ),
    );
  }
}
