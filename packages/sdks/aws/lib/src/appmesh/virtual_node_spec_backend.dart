// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_backend_virtual_service.dart';

class const VirtualNodeSpecBackend({
  /// Virtual service to use as a backend for a virtual node. See `spec.backend.virtual_service` Block for details.
  required final pulumi.Input<VirtualNodeSpecBackendVirtualService>
  virtualService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'virtualService':
          pulumi.Input.mapInputValue<
            VirtualNodeSpecBackendVirtualService,
            Map<String, dynamic>
          >(virtualService, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      virtualService: pulumi.decodeObjectInput(
        map['virtualService'],
        VirtualNodeSpecBackendVirtualService.fromMap,
      ),
    );
  }
}
