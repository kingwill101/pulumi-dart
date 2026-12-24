// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_backend_default_client_policy.dart';

class const GetVirtualNodeSpecBackendDefault({
  /// Default client policy for virtual service backends. See `spec.backend_defaults.client_policy` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecBackendDefaultClientPolicy>
  >
  clientPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientPolicies':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecBackendDefaultClientPolicy>,
            List<Map<String, dynamic>>
          >(
            clientPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecBackendDefaultClientPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientPolicies: pulumi.decodeInput(
        map['clientPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecBackendDefaultClientPolicy.fromMap,
        ),
      ),
    );
  }
}
