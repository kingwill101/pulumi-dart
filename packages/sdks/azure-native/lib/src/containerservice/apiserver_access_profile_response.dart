// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Access profile for the Fleet hub API server.
class const APIServerAccessProfileResponse({
  /// Whether to create the Fleet hub as a private cluster or not.
  final pulumi.Input<bool?>? enablePrivateCluster,

  /// Whether to enable apiserver vnet integration for the Fleet hub or not.
  final pulumi.Input<bool?>? enableVnetIntegration,

  /// The subnet to be used when apiserver vnet integration is enabled. It is required when creating a new Fleet with BYO vnet.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enablePrivateCluster': ?enablePrivateCluster,
      'enableVnetIntegration': ?enableVnetIntegration,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enablePrivateCluster: pulumi.decodeOptionalInput(
        map['enablePrivateCluster'],
        pulumi.decodeBool,
      ),
      enableVnetIntegration: pulumi.decodeOptionalInput(
        map['enableVnetIntegration'],
        pulumi.decodeBool,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
