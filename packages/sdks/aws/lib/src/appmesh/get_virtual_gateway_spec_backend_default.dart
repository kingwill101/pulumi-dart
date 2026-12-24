// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_gateway_spec_backend_default_client_policy.dart';

class const GetVirtualGatewaySpecBackendDefault({
  required final pulumi.Input<
    List<GetVirtualGatewaySpecBackendDefaultClientPolicy>
  >
  clientPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientPolicies':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecBackendDefaultClientPolicy>,
            List<Map<String, dynamic>>
          >(
            clientPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecBackendDefaultClientPolicy,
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
          GetVirtualGatewaySpecBackendDefaultClientPolicy.fromMap,
        ),
      ),
    );
  }
}
