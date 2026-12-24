// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_backend_virtual_service_client_policy_tls_validation_trust_acm.dart';
import 'virtual_node_spec_backend_virtual_service_client_policy_tls_validation_trust_file.dart';
import 'virtual_node_spec_backend_virtual_service_client_policy_tls_validation_trust_sds.dart';

class const VirtualNodeSpecBackendVirtualServiceClientPolicyTlsValidationTrust({
  /// AWS Certificate Manager (ACM) certificate. See `spec.listener.tls.certificate.acm` Block for details.
  final pulumi.Input<
    VirtualNodeSpecBackendVirtualServiceClientPolicyTlsValidationTrustAcm?
  >?
  acm,

  /// File object to send virtual node access logs to. See `spec.logging.access_log.file` Block for details.
  final pulumi.Input<
    VirtualNodeSpecBackendVirtualServiceClientPolicyTlsValidationTrustFile?
  >?
  file,

  /// TLS validation context trust for a [Secret Discovery Service](https://www.envoyproxy.io/docs/envoy/latest/configuration/security/secret#secret-discovery-service-sds) certificate. See `spec.listener.tls.validation.trust.sds` Block for details.
  final pulumi.Input<
    VirtualNodeSpecBackendVirtualServiceClientPolicyTlsValidationTrustSds?
  >?
  sds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acm':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecBackendVirtualServiceClientPolicyTlsValidationTrustAcm,
            Map<String, dynamic>
          >(acm, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecBackendVirtualServiceClientPolicyTlsValidationTrustFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'sds':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecBackendVirtualServiceClientPolicyTlsValidationTrustSds,
            Map<String, dynamic>
          >(sds, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acm: pulumi.decodeOptionalObjectInput(
        map['acm'],
        VirtualNodeSpecBackendVirtualServiceClientPolicyTlsValidationTrustAcm
            .fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        VirtualNodeSpecBackendVirtualServiceClientPolicyTlsValidationTrustFile
            .fromMap,
      ),
      sds: pulumi.decodeOptionalObjectInput(
        map['sds'],
        VirtualNodeSpecBackendVirtualServiceClientPolicyTlsValidationTrustSds
            .fromMap,
      ),
    );
  }
}
