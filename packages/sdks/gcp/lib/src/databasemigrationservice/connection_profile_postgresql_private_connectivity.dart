// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionProfilePostgresqlPrivateConnectivity({
  /// Required. The resource name (URI) of the private connection.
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
