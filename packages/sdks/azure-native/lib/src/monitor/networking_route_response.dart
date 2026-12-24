// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Networking route configuration.
class const NetworkingRouteResponse({
  /// Route path.
  final pulumi.Input<String?>? path,

  /// The port that will be configured externally. If not specified, it will use the port from the receiver definition.
  final pulumi.Input<int?>? port,

  /// The name of the previously defined receiver.
  required final pulumi.Input<String> receiver,

  /// Route subdomain.
  final pulumi.Input<String?>? subdomain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path': ?path,
      'port': ?port,
      'receiver': receiver,
      'subdomain': ?subdomain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      receiver: pulumi.decodeInput(map['receiver'], pulumi.decodeString),
      subdomain: pulumi.decodeOptionalInput(
        map['subdomain'],
        pulumi.decodeString,
      ),
    );
  }
}
