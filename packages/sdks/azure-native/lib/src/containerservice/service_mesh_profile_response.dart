// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'istio_service_mesh_response.dart';

/// Service mesh profile for a managed cluster.
class const ServiceMeshProfileResponse({
  /// Istio service mesh configuration.
  final pulumi.Input<IstioServiceMeshResponse?>? istio,

  /// Mode of the service mesh.
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'istio':
          ?pulumi.Input.mapOptionalInputValue<
            IstioServiceMeshResponse,
            Map<String, dynamic>
          >(istio, (value) => value.toMap()),
      'mode': mode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      istio: pulumi.decodeOptionalObjectInput(
        map['istio'],
        IstioServiceMeshResponse.fromMap,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
    );
  }
}
