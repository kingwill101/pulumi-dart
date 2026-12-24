// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_gateway_spec_backend_default_client_policy_tl_certificate.dart';
import 'get_virtual_gateway_spec_backend_default_client_policy_tl_validation.dart';

class const GetVirtualGatewaySpecBackendDefaultClientPolicyTl({
  required final pulumi.Input<
    List<GetVirtualGatewaySpecBackendDefaultClientPolicyTlCertificate>
  >
  certificates,
  required final pulumi.Input<bool> enforce,
  required final pulumi.Input<List<int>> ports,
  required final pulumi.Input<
    List<GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidation>
  >
  validations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecBackendDefaultClientPolicyTlCertificate>,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecBackendDefaultClientPolicyTlCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enforce': enforce,
      'ports': ports,
      'validations':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidation>,
            List<Map<String, dynamic>>
          >(
            validations,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificates: pulumi.decodeInput(
        map['certificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecBackendDefaultClientPolicyTlCertificate.fromMap,
        ),
      ),
      enforce: pulumi.decodeInput(map['enforce'], pulumi.decodeBool),
      ports: pulumi.decodeInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      validations: pulumi.decodeInput(
        map['validations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidation.fromMap,
        ),
      ),
    );
  }
}
