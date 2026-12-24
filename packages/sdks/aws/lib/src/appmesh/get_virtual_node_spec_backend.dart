// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_backend_virtual_service.dart';

class const GetVirtualNodeSpecBackend({
  /// Virtual service used as a backend for a virtual node. See `spec.backend.virtual_service` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecBackendVirtualService>>
  virtualServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'virtualServices':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecBackendVirtualService>,
            List<Map<String, dynamic>>
          >(
            virtualServices,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecBackendVirtualService,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      virtualServices: pulumi.decodeInput(
        map['virtualServices'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecBackendVirtualService.fromMap,
        ),
      ),
    );
  }
}
