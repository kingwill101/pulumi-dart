// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_mcp_tool_tls_config_ca_cert.dart';

class const ToolMcpToolTlsConfig({
  /// (Output)
  /// Specifies a list of allowed custom CA certificates for HTTPS
  /// verification.
  /// Structure is documented below.
  final pulumi.Input<List<ToolMcpToolTlsConfigCaCert>?>? caCerts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCerts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ToolMcpToolTlsConfigCaCert>,
            List<Map<String, dynamic>>
          >(
            caCerts,
            (value) =>
                pulumi.Input.encodeList<
                  ToolMcpToolTlsConfigCaCert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCerts: pulumi.decodeOptionalInput(
        map['caCerts'],
        (value) =>
            pulumi.decodeObjectList(value, ToolMcpToolTlsConfigCaCert.fromMap),
      ),
    );
  }
}
