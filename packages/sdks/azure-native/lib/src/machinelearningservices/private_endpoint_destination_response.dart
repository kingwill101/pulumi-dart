// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Private Endpoint destination for a Private Endpoint Outbound Rule for the managed network of a machine learning workspace.
class const PrivateEndpointDestinationResponse({
  /// A type definition that refers the id to an Azure Resource Manager resource.
  final pulumi.Input<String?>? serviceResourceId,
  final pulumi.Input<bool?>? sparkEnabled,

  /// Type of a managed network Outbound Rule of a machine learning workspace.
  final pulumi.Input<String?>? sparkStatus,
  final pulumi.Input<String?>? subresourceTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceResourceId': ?serviceResourceId,
      'sparkEnabled': ?sparkEnabled,
      'sparkStatus': ?sparkStatus,
      'subresourceTarget': ?subresourceTarget,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceResourceId: pulumi.decodeOptionalInput(
        map['serviceResourceId'],
        pulumi.decodeString,
      ),
      sparkEnabled: pulumi.decodeOptionalInput(
        map['sparkEnabled'],
        pulumi.decodeBool,
      ),
      sparkStatus: pulumi.decodeOptionalInput(
        map['sparkStatus'],
        pulumi.decodeString,
      ),
      subresourceTarget: pulumi.decodeOptionalInput(
        map['subresourceTarget'],
        pulumi.decodeString,
      ),
    );
  }
}
