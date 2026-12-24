// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'istio_service_mesh.dart';

/// Service mesh profile for a managed cluster.
class const ServiceMeshProfile({
  /// Istio service mesh configuration.
  final pulumi.Input<IstioServiceMesh?>? istio,

  /// Mode of the service mesh.
  required final pulumi.Input<dynamic> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'istio':
          ?pulumi.Input.mapOptionalInputValue<
            IstioServiceMesh,
            Map<String, dynamic>
          >(istio, (value) => value.toMap()),
      'mode': mode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      istio: pulumi.decodeOptionalObjectInput(
        map['istio'],
        IstioServiceMesh.fromMap,
      ),
      mode: pulumi.decodeInput(map['mode'], (value) => value),
    );
  }
}
