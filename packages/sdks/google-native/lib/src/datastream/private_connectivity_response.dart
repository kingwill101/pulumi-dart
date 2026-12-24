// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Private Connectivity
class const PrivateConnectivityResponse({
  /// A reference to a private connection resource. Format: `projects/{project}/locations/{location}/privateConnections/{name}`
  required final pulumi.Input<String> privateConnection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'privateConnection': privateConnection};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateConnection: pulumi.decodeInput(
        map['privateConnection'],
        pulumi.decodeString,
      ),
    );
  }
}
