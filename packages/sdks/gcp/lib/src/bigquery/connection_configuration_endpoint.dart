// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionConfigurationEndpoint({
  /// Host and port in the format of `host:port` for the connector endpoint.
  final pulumi.Input<String?>? hostPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hostPort': ?hostPort};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostPort: pulumi.decodeOptionalInput(
        map['hostPort'],
        pulumi.decodeString,
      ),
    );
  }
}
