// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration of a virtual network to which API Management service is deployed.
class const VirtualNetworkConfiguration({
  /// The full resource ID of a subnet in a virtual network to deploy the API Management service in.
  final pulumi.Input<String?>? subnetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subnetResourceId': ?subnetResourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subnetResourceId: pulumi.decodeOptionalInput(
        map['subnetResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
