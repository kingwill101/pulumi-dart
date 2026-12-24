// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a container endpoint.
class const EndpointPropertiesResponse({
  /// The name of the endpoint.
  required final pulumi.Input<String> name,

  /// Port used by the container.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'port': ?port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
