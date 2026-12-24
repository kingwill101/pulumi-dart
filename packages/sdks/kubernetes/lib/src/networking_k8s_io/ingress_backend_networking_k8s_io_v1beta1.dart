import 'package:pulumi/pulumi.dart' as pulumi;

import '../core/typed_local_object_reference.dart';

/// IngressBackend describes all endpoints for a given service and port.
class const IngressBackendNetworkingK8sIoV1beta1({
  /// Resource is an ObjectRef to another Kubernetes resource in the namespace of the Ingress object. If resource is specified, serviceName and servicePort must not be specified.
  final pulumi.Input<TypedLocalObjectReference?>? resource,

  /// Specifies the name of the referenced service.
  required final pulumi.Input<String> serviceName,

  /// Specifies the port of the referenced service.
  required final pulumi.Input<dynamic> servicePort,
}) {
  /// Typed view of [servicePort].
  pulumi.Output<pulumi.StringOrInt> get servicePortValue => servicePort
      .toOutput()
      .apply<pulumi.StringOrInt>(pulumi.StringOrInt.fromValue);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resource':
          ?pulumi.Input.mapOptionalInputValue<
            TypedLocalObjectReference,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
      'serviceName': serviceName,
      'servicePort': servicePort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resource: pulumi.decodeOptionalObjectInput(
        map['resource'],
        TypedLocalObjectReference.fromMap,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      servicePort: pulumi.decodeInput(map['servicePort'], (value) => value),
    );
  }
}
