// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_gateway_spec_listener_tls_certificate_acm.dart';
import 'virtual_gateway_spec_listener_tls_certificate_file.dart';
import 'virtual_gateway_spec_listener_tls_certificate_sds.dart';

class const VirtualGatewaySpecListenerTlsCertificate({
  /// AWS Certificate Manager (ACM) certificate.
  final pulumi.Input<VirtualGatewaySpecListenerTlsCertificateAcm?>? acm,
  final pulumi.Input<VirtualGatewaySpecListenerTlsCertificateFile?>? file,

  /// TLS validation context trust for a [Secret Discovery Service](https://www.envoyproxy.io/docs/envoy/latest/configuration/security/secret#secret-discovery-service-sds) certificate.
  final pulumi.Input<VirtualGatewaySpecListenerTlsCertificateSds?>? sds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acm':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecListenerTlsCertificateAcm,
            Map<String, dynamic>
          >(acm, (value) => value.toMap()),
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecListenerTlsCertificateFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'sds':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecListenerTlsCertificateSds,
            Map<String, dynamic>
          >(sds, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acm: pulumi.decodeOptionalObjectInput(
        map['acm'],
        VirtualGatewaySpecListenerTlsCertificateAcm.fromMap,
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        VirtualGatewaySpecListenerTlsCertificateFile.fromMap,
      ),
      sds: pulumi.decodeOptionalObjectInput(
        map['sds'],
        VirtualGatewaySpecListenerTlsCertificateSds.fromMap,
      ),
    );
  }
}
