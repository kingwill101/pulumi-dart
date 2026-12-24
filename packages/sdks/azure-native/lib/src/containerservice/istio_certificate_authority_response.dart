// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'istio_plugin_certificate_authority_response.dart';

/// Istio Service Mesh Certificate Authority (CA) configuration. For now, we only support plugin certificates as described here https://aka.ms/asm-plugin-ca
class const IstioCertificateAuthorityResponse({
  /// Plugin certificates information for Service Mesh.
  final pulumi.Input<IstioPluginCertificateAuthorityResponse?>? plugin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'plugin':
          ?pulumi.Input.mapOptionalInputValue<
            IstioPluginCertificateAuthorityResponse,
            Map<String, dynamic>
          >(plugin, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      plugin: pulumi.decodeOptionalObjectInput(
        map['plugin'],
        IstioPluginCertificateAuthorityResponse.fromMap,
      ),
    );
  }
}
