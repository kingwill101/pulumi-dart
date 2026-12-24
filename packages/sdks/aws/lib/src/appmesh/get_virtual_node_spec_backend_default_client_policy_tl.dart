// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_backend_default_client_policy_tl_certificate.dart';
import 'get_virtual_node_spec_backend_default_client_policy_tl_validation.dart';

class const GetVirtualNodeSpecBackendDefaultClientPolicyTl({
  /// Listener's TLS certificate. See `spec.listener.tls.certificate` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecBackendDefaultClientPolicyTlCertificate>
  >
  certificates,

  /// Whether the policy is enforced.
  required final pulumi.Input<bool> enforce,

  /// One or more ports that the policy is enforced for.
  required final pulumi.Input<List<int>> ports,

  /// Listener's TLS validation context. See `spec.listener.tls.validation` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecBackendDefaultClientPolicyTlValidation>
  >
  validations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecBackendDefaultClientPolicyTlCertificate>,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecBackendDefaultClientPolicyTlCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enforce': enforce,
      'ports': ports,
      'validations':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecBackendDefaultClientPolicyTlValidation>,
            List<Map<String, dynamic>>
          >(
            validations,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecBackendDefaultClientPolicyTlValidation,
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
          GetVirtualNodeSpecBackendDefaultClientPolicyTlCertificate.fromMap,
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
          GetVirtualNodeSpecBackendDefaultClientPolicyTlValidation.fromMap,
        ),
      ),
    );
  }
}
