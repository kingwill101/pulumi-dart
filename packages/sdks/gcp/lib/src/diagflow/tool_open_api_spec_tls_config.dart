// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_open_api_spec_tls_config_ca_cert.dart';

class const ToolOpenApiSpecTlsConfig({
  /// Specifies a list of allowed custom CA certificates for HTTPS verification.
  /// Structure is documented below.
  required final pulumi.Input<List<ToolOpenApiSpecTlsConfigCaCert>> caCerts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCerts':
          pulumi.Input.mapInputValue<
            List<ToolOpenApiSpecTlsConfigCaCert>,
            List<Map<String, dynamic>>
          >(
            caCerts,
            (value) =>
                pulumi.Input.encodeList<
                  ToolOpenApiSpecTlsConfigCaCert,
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
          ToolOpenApiSpecTlsConfigCaCert.fromMap,
        ),
      ),
    );
  }
}
