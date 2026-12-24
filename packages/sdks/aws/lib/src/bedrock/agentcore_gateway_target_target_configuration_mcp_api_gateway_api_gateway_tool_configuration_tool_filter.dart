// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayTargetTargetConfigurationMcpApiGatewayApiGatewayToolConfigurationToolFilter({
  /// Resource path to match in the REST API. Supports exact paths (for example, `/pets`) or wildcard paths (for example, `/pets/*` to match all paths under `/pets`). Must match existing paths in the REST API.
  required final pulumi.Input<String> filterPath,

  /// List of HTTP methods to filter for. Valid values: `GET`, `DELETE`, `HEAD`, `OPTIONS`, `PATCH`, `PUT` and `POST`.
  required final pulumi.Input<List<String>> methods,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filterPath': filterPath, 'methods': methods};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterPath: pulumi.decodeInput(map['filterPath'], pulumi.decodeString),
      methods: pulumi.decodeInput(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
