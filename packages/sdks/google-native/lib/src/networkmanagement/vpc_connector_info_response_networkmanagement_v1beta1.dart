// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For display only. Metadata associated with a VPC connector.
class const VpcConnectorInfoResponseNetworkmanagementV1beta1({
  /// Name of a VPC connector.
  required final pulumi.Input<String> displayName,

  /// Location in which the VPC connector is deployed.
  required final pulumi.Input<String> location,

  /// URI of a VPC connector.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'location': location,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
