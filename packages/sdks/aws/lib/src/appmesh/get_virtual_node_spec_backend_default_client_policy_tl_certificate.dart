// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_backend_default_client_policy_tl_certificate_file.dart';
import 'get_virtual_node_spec_backend_default_client_policy_tl_certificate_sd.dart';

class const GetVirtualNodeSpecBackendDefaultClientPolicyTlCertificate({
  /// File object to send virtual node access logs to. See `spec.logging.access_log.file` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecBackendDefaultClientPolicyTlCertificateFile>
  >
  files,

  /// TLS validation context trust for a [Secret Discovery Service](https://www.envoyproxy.io/docs/envoy/latest/configuration/security/secret#secret-discovery-service-sds) certificate. See `spec.listener.tls.validation.trust.sds` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecBackendDefaultClientPolicyTlCertificateSd>
  >
  sds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'files':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecBackendDefaultClientPolicyTlCertificateFile>,
            List<Map<String, dynamic>>
          >(
            files,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecBackendDefaultClientPolicyTlCertificateFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sds':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecBackendDefaultClientPolicyTlCertificateSd>,
            List<Map<String, dynamic>>
          >(
            sds,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecBackendDefaultClientPolicyTlCertificateSd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      files: pulumi.decodeInput(
        map['files'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecBackendDefaultClientPolicyTlCertificateFile.fromMap,
        ),
      ),
      sds: pulumi.decodeInput(
        map['sds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecBackendDefaultClientPolicyTlCertificateSd.fromMap,
        ),
      ),
    );
  }
}
