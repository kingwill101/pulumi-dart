import 'package:pulumi/pulumi.dart' as pulumi;

import '../core/typed_local_object_reference_patch.dart';

/// IngressBackend describes all endpoints for a given service and port.
class const IngressBackendPatchNetworkingK8sIoV1beta1({
  /// Resource is an ObjectRef to another Kubernetes resource in the namespace of the Ingress object. If resource is specified, serviceName and servicePort must not be specified.
  final pulumi.Input<TypedLocalObjectReferencePatch?>? resource,

  /// Specifies the name of the referenced service.
  final pulumi.Input<String?>? serviceName,

  /// Specifies the port of the referenced service.
  final pulumi.Input<dynamic>? servicePort,
}) {
  /// Typed view of [servicePort].
  pulumi.Output<pulumi.StringOrInt?>? get servicePortValue =>
      servicePort?.toOutput().apply<pulumi.StringOrInt?>(
        (value) => value == null ? null : pulumi.StringOrInt.fromValue(value),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resource':
          ?pulumi.Input.mapOptionalInputValue<
            TypedLocalObjectReferencePatch,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
      'serviceName': ?serviceName,
      'servicePort': ?servicePort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resource: pulumi.decodeOptionalObjectInput(
        map['resource'],
        TypedLocalObjectReferencePatch.fromMap,
      ),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      servicePort: pulumi.decodeOptionalInput(
        map['servicePort'],
        (value) => value,
      ),
    );
  }
}
