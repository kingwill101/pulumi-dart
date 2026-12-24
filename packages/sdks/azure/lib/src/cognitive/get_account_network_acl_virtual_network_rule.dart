// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountNetworkAclVirtualNetworkRule({
  /// Whether missing vnet service endpoint is ignored or not.
  required final pulumi.Input<bool> ignoreMissingVnetServiceEndpoint,

  /// The ID of the subnet which is able to access this Cognitive Services Account.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ignoreMissingVnetServiceEndpoint': ignoreMissingVnetServiceEndpoint,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ignoreMissingVnetServiceEndpoint: pulumi.decodeInput(
        map['ignoreMissingVnetServiceEndpoint'],
        pulumi.decodeBool,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
