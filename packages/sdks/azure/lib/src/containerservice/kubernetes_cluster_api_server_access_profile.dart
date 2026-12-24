// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterApiServerAccessProfile({
  /// Set of authorized IP ranges to allow access to API server, e.g. ["198.51.100.0/24"].
  final pulumi.Input<List<String>?>? authorizedIpRanges,

  /// The ID of the Subnet where the API server endpoint is delegated to.
  final pulumi.Input<String?>? subnetId,

  /// Whether to enable virtual network integration for the API Server. Defaults to `false`.
  final pulumi.Input<bool?>? virtualNetworkIntegrationEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedIpRanges': ?authorizedIpRanges,
      'subnetId': ?subnetId,
      'virtualNetworkIntegrationEnabled': ?virtualNetworkIntegrationEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizedIpRanges: pulumi.decodeOptionalInput(
        map['authorizedIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      virtualNetworkIntegrationEnabled: pulumi.decodeOptionalInput(
        map['virtualNetworkIntegrationEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
