// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../core/typed_local_object_reference_patch.dart';
import 'ingress_service_backend_patch.dart';

/// IngressBackend describes all endpoints for a given service and port.
class const IngressBackendPatch({
  /// resource is an ObjectRef to another Kubernetes resource in the namespace of the Ingress object. If resource is specified, a service.Name and service.Port must not be specified. This is a mutually exclusive setting with "Service".
  final pulumi.Input<TypedLocalObjectReferencePatch?>? resource,

  /// service references a service as a backend. This is a mutually exclusive setting with "Resource".
  final pulumi.Input<IngressServiceBackendPatch?>? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resource':
          ?pulumi.Input.mapOptionalInputValue<
            TypedLocalObjectReferencePatch,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
      'service':
          ?pulumi.Input.mapOptionalInputValue<
            IngressServiceBackendPatch,
            Map<String, dynamic>
          >(service, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resource: pulumi.decodeOptionalObjectInput(
        map['resource'],
        TypedLocalObjectReferencePatch.fromMap,
      ),
      service: pulumi.decodeOptionalObjectInput(
        map['service'],
        IngressServiceBackendPatch.fromMap,
      ),
    );
  }
}
