// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standalone_gateway_sku.dart';

/// {@template pulumi_apimanagement_standalone_gateway_standalone_gateway_args_doc}
/// The set of arguments for StandaloneGateway.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_standalone_gateway_standalone_gateway_args_doc}
class const StandaloneGatewayArgs({
  /// Specifies the subnet ID in which the backend systems are hosted. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? backendSubnetId,

  /// Specifies the Azure Region where the API Management Standalone Gateway should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name which should be used for this API Management Standalone Gateway. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the Resource Group where the API Management Standalone Gateway should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `sku` block as defined below.
  required final pulumi.Input<StandaloneGatewaySku> sku,

  /// A mapping of tags which should be assigned to the API Management Standalone Gateway. Changing this forces a new resource to be created.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the type of VPN in which API Management gateway needs to be configured. Possible values are `External` and `Internal`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? virtualNetworkType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendSubnetId': ?backendSubnetId,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'sku':
          pulumi.Input.mapInputValue<
            StandaloneGatewaySku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
      'virtualNetworkType': ?virtualNetworkType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendSubnetId: pulumi.decodeOptionalInput(
        map['backendSubnetId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], StandaloneGatewaySku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetworkType: pulumi.decodeOptionalInput(
        map['virtualNetworkType'],
        pulumi.decodeString,
      ),
    );
  }
}
