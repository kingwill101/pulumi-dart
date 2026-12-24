// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ServiceDirectoryConfig represents Service Directory configuration for a connection.
class const GoogleDevtoolsCloudbuildV2ServiceDirectoryConfigResponse({
  /// The Service Directory service name. Format: projects/{project}/locations/{location}/namespaces/{namespace}/services/{service}.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'service': service};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
