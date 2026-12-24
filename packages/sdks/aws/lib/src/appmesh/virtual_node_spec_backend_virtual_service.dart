// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_backend_virtual_service_client_policy.dart';

class const VirtualNodeSpecBackendVirtualService({
  /// Default client policy for virtual service backends. See `spec.backend_defaults.client_policy` Block for details.
  final pulumi.Input<VirtualNodeSpecBackendVirtualServiceClientPolicy?>?
  clientPolicy,

  /// Name of the virtual service that is acting as a virtual node backend. Must be between 1 and 255 characters in length.
  required final pulumi.Input<String> virtualServiceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecBackendVirtualServiceClientPolicy,
            Map<String, dynamic>
          >(clientPolicy, (value) => value.toMap()),
      'virtualServiceName': virtualServiceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientPolicy: pulumi.decodeOptionalObjectInput(
        map['clientPolicy'],
        VirtualNodeSpecBackendVirtualServiceClientPolicy.fromMap,
      ),
      virtualServiceName: pulumi.decodeInput(
        map['virtualServiceName'],
        pulumi.decodeString,
      ),
    );
  }
}
