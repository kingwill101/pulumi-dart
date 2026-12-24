// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_gateway_spec_backend_default_client_policy_tl.dart';

class const GetVirtualGatewaySpecBackendDefaultClientPolicy({
  required final pulumi.Input<
    List<GetVirtualGatewaySpecBackendDefaultClientPolicyTl>
  >
  tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tls':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecBackendDefaultClientPolicyTl>,
            List<Map<String, dynamic>>
          >(
            tls,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecBackendDefaultClientPolicyTl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tls: pulumi.decodeInput(
        map['tls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecBackendDefaultClientPolicyTl.fromMap,
        ),
      ),
    );
  }
}
