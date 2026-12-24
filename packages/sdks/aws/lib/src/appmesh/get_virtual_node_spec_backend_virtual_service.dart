// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_backend_virtual_service_client_policy.dart';

class const GetVirtualNodeSpecBackendVirtualService({
  /// Default client policy for virtual service backends. See `spec.backend_defaults.client_policy` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecBackendVirtualServiceClientPolicy>
  >
  clientPolicies,

  /// Name of the virtual service that is acting as a virtual node backend.
  required final pulumi.Input<String> virtualServiceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientPolicies':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecBackendVirtualServiceClientPolicy>,
            List<Map<String, dynamic>>
          >(
            clientPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecBackendVirtualServiceClientPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualServiceName': virtualServiceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientPolicies: pulumi.decodeInput(
        map['clientPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecBackendVirtualServiceClientPolicy.fromMap,
        ),
      ),
      virtualServiceName: pulumi.decodeInput(
        map['virtualServiceName'],
        pulumi.decodeString,
      ),
    );
  }
}
