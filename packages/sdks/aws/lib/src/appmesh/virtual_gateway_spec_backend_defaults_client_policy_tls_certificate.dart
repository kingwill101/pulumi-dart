// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_gateway_spec_backend_defaults_client_policy_tls_certificate_file.dart';
import 'virtual_gateway_spec_backend_defaults_client_policy_tls_certificate_sds.dart';

class const VirtualGatewaySpecBackendDefaultsClientPolicyTlsCertificate({
  final pulumi.Input<
    VirtualGatewaySpecBackendDefaultsClientPolicyTlsCertificateFile?
  >?
  file,

  /// TLS validation context trust for a [Secret Discovery Service](https://www.envoyproxy.io/docs/envoy/latest/configuration/security/secret#secret-discovery-service-sds) certificate.
  final pulumi.Input<
    VirtualGatewaySpecBackendDefaultsClientPolicyTlsCertificateSds?
  >?
  sds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecBackendDefaultsClientPolicyTlsCertificateFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'sds':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecBackendDefaultsClientPolicyTlsCertificateSds,
            Map<String, dynamic>
          >(sds, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        VirtualGatewaySpecBackendDefaultsClientPolicyTlsCertificateFile.fromMap,
      ),
      sds: pulumi.decodeOptionalObjectInput(
        map['sds'],
        VirtualGatewaySpecBackendDefaultsClientPolicyTlsCertificateSds.fromMap,
      ),
    );
  }
}
