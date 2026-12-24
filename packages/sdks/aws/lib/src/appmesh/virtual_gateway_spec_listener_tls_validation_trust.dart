// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_gateway_spec_listener_tls_validation_trust_file.dart';
import 'virtual_gateway_spec_listener_tls_validation_trust_sds.dart';

class const VirtualGatewaySpecListenerTlsValidationTrust({
  final pulumi.Input<VirtualGatewaySpecListenerTlsValidationTrustFile?>? file,

  /// TLS validation context trust for a [Secret Discovery Service](https://www.envoyproxy.io/docs/envoy/latest/configuration/security/secret#secret-discovery-service-sds) certificate.
  final pulumi.Input<VirtualGatewaySpecListenerTlsValidationTrustSds?>? sds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecListenerTlsValidationTrustFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'sds':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecListenerTlsValidationTrustSds,
            Map<String, dynamic>
          >(sds, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        VirtualGatewaySpecListenerTlsValidationTrustFile.fromMap,
      ),
      sds: pulumi.decodeOptionalObjectInput(
        map['sds'],
        VirtualGatewaySpecListenerTlsValidationTrustSds.fromMap,
      ),
    );
  }
}
