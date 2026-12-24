// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_listener_tls_validation_trust_file.dart';
import 'virtual_node_spec_listener_tls_validation_trust_sds.dart';

class const VirtualNodeSpecListenerTlsValidationTrust({
  /// File object to send virtual node access logs to. See `spec.logging.access_log.file` Block for details.
  final pulumi.Input<VirtualNodeSpecListenerTlsValidationTrustFile?>? file,

  /// TLS validation context trust for a [Secret Discovery Service](https://www.envoyproxy.io/docs/envoy/latest/configuration/security/secret#secret-discovery-service-sds) certificate. See `spec.listener.tls.validation.trust.sds` Block for details.
  final pulumi.Input<VirtualNodeSpecListenerTlsValidationTrustSds?>? sds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecListenerTlsValidationTrustFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'sds':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecListenerTlsValidationTrustSds,
            Map<String, dynamic>
          >(sds, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        VirtualNodeSpecListenerTlsValidationTrustFile.fromMap,
      ),
      sds: pulumi.decodeOptionalObjectInput(
        map['sds'],
        VirtualNodeSpecListenerTlsValidationTrustSds.fromMap,
      ),
    );
  }
}
