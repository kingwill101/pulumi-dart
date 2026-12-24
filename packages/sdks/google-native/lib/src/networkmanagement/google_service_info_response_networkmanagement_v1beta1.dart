// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For display only. Details of a Google Service sending packets to a VPC network. Although the source IP might be a publicly routable address, some Google Services use special routes within Google production infrastructure to reach Compute Engine Instances. https://cloud.google.com/vpc/docs/routes#special_return_paths
class const GoogleServiceInfoResponseNetworkmanagementV1beta1({
  /// Recognized type of a Google Service.
  required final pulumi.Input<String> googleServiceType,

  /// Source IP address.
  required final pulumi.Input<String> sourceIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'googleServiceType': googleServiceType,
      'sourceIp': sourceIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      googleServiceType: pulumi.decodeInput(
        map['googleServiceType'],
        pulumi.decodeString,
      ),
      sourceIp: pulumi.decodeInput(map['sourceIp'], pulumi.decodeString),
    );
  }
}
