// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network access control rules for the endpoints.
class const DataCollectionEndpointResponseNetworkAcls({
  /// The configuration to set whether network access from public internet to the endpoints are allowed.
  final pulumi.Input<String?>? publicNetworkAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'publicNetworkAccess': ?publicNetworkAccess};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
    );
  }
}
