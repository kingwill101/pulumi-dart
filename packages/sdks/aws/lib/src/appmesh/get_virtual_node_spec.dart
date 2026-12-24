// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_backend.dart';
import 'get_virtual_node_spec_backend_default.dart';
import 'get_virtual_node_spec_listener.dart';
import 'get_virtual_node_spec_logging.dart';
import 'get_virtual_node_spec_service_discovery.dart';

class const GetVirtualNodeSpec({
  /// Defaults for backends. See `spec.backend_defaults` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecBackendDefault>>
  backendDefaults,

  /// Backends to which the virtual node sends outbound traffic. See `spec.backend` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecBackend>> backends,

  /// Listeners from which the virtual node receives inbound traffic. See `spec.listener` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecListener>> listeners,

  /// Inbound and outbound access logging information for the virtual node. See `spec.logging` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecLogging>> loggings,

  /// Service discovery information for the virtual node. See `spec.service_discovery` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecServiceDiscovery>>
  serviceDiscoveries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendDefaults':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecBackendDefault>,
            List<Map<String, dynamic>>
          >(
            backendDefaults,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecBackendDefault,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'backends':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecBackend>,
            List<Map<String, dynamic>>
          >(
            backends,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecBackend,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'listeners':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecListener>,
            List<Map<String, dynamic>>
          >(
            listeners,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecListener,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loggings':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecLogging>,
            List<Map<String, dynamic>>
          >(
            loggings,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecLogging,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceDiscoveries':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecServiceDiscovery>,
            List<Map<String, dynamic>>
          >(
            serviceDiscoveries,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecServiceDiscovery,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendDefaults: pulumi.decodeInput(
        map['backendDefaults'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecBackendDefault.fromMap,
        ),
      ),
      backends: pulumi.decodeInput(
        map['backends'],
        (value) =>
            pulumi.decodeObjectList(value, GetVirtualNodeSpecBackend.fromMap),
      ),
      listeners: pulumi.decodeInput(
        map['listeners'],
        (value) =>
            pulumi.decodeObjectList(value, GetVirtualNodeSpecListener.fromMap),
      ),
      loggings: pulumi.decodeInput(
        map['loggings'],
        (value) =>
            pulumi.decodeObjectList(value, GetVirtualNodeSpecLogging.fromMap),
      ),
      serviceDiscoveries: pulumi.decodeInput(
        map['serviceDiscoveries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecServiceDiscovery.fromMap,
        ),
      ),
    );
  }
}
