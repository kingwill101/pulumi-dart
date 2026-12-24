// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridcompute_gateway_args_doc}
/// The set of arguments for Gateway.
/// {@endtemplate}
/// {@macro pulumi_hybridcompute_gateway_args_doc}
class const GatewayArgs({
  /// Specifies the list of features that are enabled for this Gateway.
  final pulumi.Input<List<String>?>? allowedFeatures,

  /// The name of the Gateway.
  final pulumi.Input<String?>? gatewayName,

  /// The type of the Gateway resource.
  final pulumi.Input<dynamic>? gatewayType,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedFeatures': ?allowedFeatures,
      'gatewayName': ?gatewayName,
      'gatewayType': ?gatewayType,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedFeatures: pulumi.decodeOptionalInput(
        map['allowedFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gatewayName: pulumi.decodeOptionalInput(
        map['gatewayName'],
        pulumi.decodeString,
      ),
      gatewayType: pulumi.decodeOptionalInput(
        map['gatewayType'],
        (value) => value,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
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
    );
  }
}
