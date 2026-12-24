// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_open_api_tool_tls_config_ca_cert.dart';

class const ToolOpenApiToolTlsConfig({
  /// (Output)
  /// Specifies a list of allowed custom CA certificates for HTTPS
  /// verification.
  /// Structure is documented below.
  final pulumi.Input<List<ToolOpenApiToolTlsConfigCaCert>?>? caCerts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCerts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ToolOpenApiToolTlsConfigCaCert>,
            List<Map<String, dynamic>>
          >(
            caCerts,
            (value) =>
                pulumi.Input.encodeList<
                  ToolOpenApiToolTlsConfigCaCert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCerts: pulumi.decodeOptionalInput(
        map['caCerts'],
        (value) => pulumi.decodeObjectList(
          value,
          ToolOpenApiToolTlsConfigCaCert.fromMap,
        ),
      ),
    );
  }
}
