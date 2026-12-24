// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_backend_virtual_service_client_policy_tl_certificate.dart';
import 'get_virtual_node_spec_backend_virtual_service_client_policy_tl_validation.dart';

class const GetVirtualNodeSpecBackendVirtualServiceClientPolicyTl({
  /// Listener's TLS certificate. See `spec.listener.tls.certificate` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlCertificate>
  >
  certificates,

  /// Whether the policy is enforced.
  required final pulumi.Input<bool> enforce,

  /// One or more ports that the policy is enforced for.
  required final pulumi.Input<List<int>> ports,

  /// Listener's TLS validation context. See `spec.listener.tls.validation` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlValidation>
  >
  validations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates':
          pulumi.Input.mapInputValue<
            List<
              GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlCertificate
            >,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enforce': enforce,
      'ports': ports,
      'validations':
          pulumi.Input.mapInputValue<
            List<
              GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlValidation
            >,
            List<Map<String, dynamic>>
          >(
            validations,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlValidation,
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
          GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlCertificate
              .fromMap,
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
          GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlValidation
              .fromMap,
        ),
      ),
    );
  }
}
