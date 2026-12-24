// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_backend_port_patch.dart';

/// IngressServiceBackend references a Kubernetes Service as a Backend.
class const IngressServiceBackendPatch({
  /// name is the referenced service. The service must exist in the same namespace as the Ingress object.
  final pulumi.Input<String?>? name,

  /// port of the referenced service. A port name or port number is required for a IngressServiceBackend.
  final pulumi.Input<ServiceBackendPortPatch?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'port':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceBackendPortPatch,
            Map<String, dynamic>
          >(port, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptionalObjectInput(
        map['port'],
        ServiceBackendPortPatch.fromMap,
      ),
    );
  }
}
