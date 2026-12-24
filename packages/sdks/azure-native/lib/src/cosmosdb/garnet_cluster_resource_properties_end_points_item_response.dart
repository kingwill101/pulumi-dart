// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Endpoint for clients to connect to the cluster.
class const GarnetClusterResourcePropertiesEndPointsItemResponse({
  /// Ipv4 address of the endpoint.
  final pulumi.Input<String?>? ipAddress,

  /// Port number.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipAddress': ?ipAddress, 'port': ?port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
