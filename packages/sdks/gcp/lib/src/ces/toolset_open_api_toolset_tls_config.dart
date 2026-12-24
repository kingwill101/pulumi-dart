// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'toolset_open_api_toolset_tls_config_ca_cert.dart';

class const ToolsetOpenApiToolsetTlsConfig({
  /// Specifies a list of allowed custom CA certificates for HTTPS
  /// verification.
  /// Structure is documented below.
  required final pulumi.Input<List<ToolsetOpenApiToolsetTlsConfigCaCert>>
  caCerts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCerts':
          pulumi.Input.mapInputValue<
            List<ToolsetOpenApiToolsetTlsConfigCaCert>,
            List<Map<String, dynamic>>
          >(
            caCerts,
            (value) =>
                pulumi.Input.encodeList<
                  ToolsetOpenApiToolsetTlsConfigCaCert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCerts: pulumi.decodeInput(
        map['caCerts'],
        (value) => pulumi.decodeObjectList(
          value,
          ToolsetOpenApiToolsetTlsConfigCaCert.fromMap,
        ),
      ),
    );
  }
}
