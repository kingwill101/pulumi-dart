// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// URI Endpoints to access sessions associated with the Environment.
class const GoogleCloudDataplexV1EnvironmentEndpointsResponse({
  /// URI to serve notebook APIs
  required final pulumi.Input<String> notebooks,

  /// URI to serve SQL APIs
  required final pulumi.Input<String> sql,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'notebooks': notebooks, 'sql': sql};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notebooks: pulumi.decodeInput(map['notebooks'], pulumi.decodeString),
      sql: pulumi.decodeInput(map['sql'], pulumi.decodeString),
    );
  }
}
