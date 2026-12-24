// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_backend.dart';
import 'virtual_node_spec_backend_defaults.dart';
import 'virtual_node_spec_listener.dart';
import 'virtual_node_spec_logging.dart';
import 'virtual_node_spec_service_discovery.dart';

class const VirtualNodeSpec({
  /// Defaults for backends. See `spec.backend_defaults` Block for details.
  final pulumi.Input<VirtualNodeSpecBackendDefaults?>? backendDefaults,

  /// Backends to which the virtual node is expected to send outbound traffic. See `spec.backend` Block for details.
  final pulumi.Input<List<VirtualNodeSpecBackend>?>? backends,

  /// Listeners from which the virtual node is expected to receive inbound traffic. See `spec.listener` Block for details.
  final pulumi.Input<List<VirtualNodeSpecListener>?>? listeners,

  /// Inbound and outbound access logging information for the virtual node. See `spec.logging` Block for details.
  final pulumi.Input<VirtualNodeSpecLogging?>? logging,

  /// Service discovery information for the virtual node. See `spec.service_discovery` Block for details.
  final pulumi.Input<VirtualNodeSpecServiceDiscovery?>? serviceDiscovery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendDefaults':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecBackendDefaults,
            Map<String, dynamic>
          >(backendDefaults, (value) => value.toMap()),
      'backends':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNodeSpecBackend>,
            List<Map<String, dynamic>>
          >(
            backends,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNodeSpecBackend,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'listeners':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNodeSpecListener>,
            List<Map<String, dynamic>>
          >(
            listeners,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNodeSpecListener,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logging':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecLogging,
            Map<String, dynamic>
          >(logging, (value) => value.toMap()),
      'serviceDiscovery':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecServiceDiscovery,
            Map<String, dynamic>
          >(serviceDiscovery, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendDefaults: pulumi.decodeOptionalObjectInput(
        map['backendDefaults'],
        VirtualNodeSpecBackendDefaults.fromMap,
      ),
      backends: pulumi.decodeOptionalInput(
        map['backends'],
        (value) =>
            pulumi.decodeObjectList(value, VirtualNodeSpecBackend.fromMap),
      ),
      listeners: pulumi.decodeOptionalInput(
        map['listeners'],
        (value) =>
            pulumi.decodeObjectList(value, VirtualNodeSpecListener.fromMap),
      ),
      logging: pulumi.decodeOptionalObjectInput(
        map['logging'],
        VirtualNodeSpecLogging.fromMap,
      ),
      serviceDiscovery: pulumi.decodeOptionalObjectInput(
        map['serviceDiscovery'],
        VirtualNodeSpecServiceDiscovery.fromMap,
      ),
    );
  }
}
