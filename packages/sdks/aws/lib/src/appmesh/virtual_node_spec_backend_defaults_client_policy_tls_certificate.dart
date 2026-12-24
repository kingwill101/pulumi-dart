// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_backend_defaults_client_policy_tls_certificate_file.dart';
import 'virtual_node_spec_backend_defaults_client_policy_tls_certificate_sds.dart';

class const VirtualNodeSpecBackendDefaultsClientPolicyTlsCertificate({
  /// File object to send virtual node access logs to. See `spec.logging.access_log.file` Block for details.
  final pulumi.Input<
    VirtualNodeSpecBackendDefaultsClientPolicyTlsCertificateFile?
  >?
  file,

  /// TLS validation context trust for a [Secret Discovery Service](https://www.envoyproxy.io/docs/envoy/latest/configuration/security/secret#secret-discovery-service-sds) certificate. See `spec.listener.tls.validation.trust.sds` Block for details.
  final pulumi.Input<
    VirtualNodeSpecBackendDefaultsClientPolicyTlsCertificateSds?
  >?
  sds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecBackendDefaultsClientPolicyTlsCertificateFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'sds':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecBackendDefaultsClientPolicyTlsCertificateSds,
            Map<String, dynamic>
          >(sds, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        VirtualNodeSpecBackendDefaultsClientPolicyTlsCertificateFile.fromMap,
      ),
      sds: pulumi.decodeOptionalObjectInput(
        map['sds'],
        VirtualNodeSpecBackendDefaultsClientPolicyTlsCertificateSds.fromMap,
      ),
    );
  }
}
