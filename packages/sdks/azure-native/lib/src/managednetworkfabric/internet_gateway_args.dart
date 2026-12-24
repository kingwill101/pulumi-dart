// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_internet_gateway_args_doc}
/// The set of arguments for InternetGateway.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_internet_gateway_args_doc}
class const InternetGatewayArgs({
  /// Switch configuration description.
  final pulumi.Input<String?>? annotation,

  /// Name of the Internet Gateway.
  final pulumi.Input<String?>? internetGatewayName,

  /// ARM Resource ID of the Internet Gateway Rule.
  final pulumi.Input<String?>? internetGatewayRuleId,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// ARM Resource ID of the Network Fabric Controller.
  required final pulumi.Input<String> networkFabricControllerId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Gateway Type of the resource.
  required final pulumi.Input<dynamic> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotation': ?annotation,
      'internetGatewayName': ?internetGatewayName,
      'internetGatewayRuleId': ?internetGatewayRuleId,
      'location': ?location,
      'networkFabricControllerId': networkFabricControllerId,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      internetGatewayName: pulumi.decodeOptionalInput(
        map['internetGatewayName'],
        pulumi.decodeString,
      ),
      internetGatewayRuleId: pulumi.decodeOptionalInput(
        map['internetGatewayRuleId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkFabricControllerId: pulumi.decodeInput(
        map['networkFabricControllerId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
