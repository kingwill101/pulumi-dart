// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceManagementPrivateLinkEndpointConnectionsResponse({
  /// The private endpoint connections.
  final pulumi.Input<List<String>?>? privateEndpointConnections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateEndpointConnections': ?privateEndpointConnections,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateEndpointConnections: pulumi.decodeOptionalInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
