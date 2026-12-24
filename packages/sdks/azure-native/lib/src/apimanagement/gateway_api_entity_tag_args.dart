// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'provisioning_state.dart';

/// {@template pulumi_apimanagement_gateway_api_entity_tag_args_doc}
/// The set of arguments for GatewayApiEntityTag.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_gateway_api_entity_tag_args_doc}
class const GatewayApiEntityTagArgs({
  /// API identifier. Must be unique in the current API Management service instance.
  final pulumi.Input<String?>? apiId,

  /// Gateway entity identifier. Must be unique in the current API Management service instance. Must not have value 'managed'
  required final pulumi.Input<String> gatewayId,

  /// Provisioning state.
  final pulumi.Input<ProvisioningState?>? provisioningState,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': ?apiId,
      'gatewayId': gatewayId,
      'provisioningState':
          ?pulumi.Input.mapOptionalInputValue<ProvisioningState, String>(
            provisioningState,
            (value) => value.wireValue,
          ),
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeOptionalInput(map['apiId'], pulumi.decodeString),
      gatewayId: pulumi.decodeInput(map['gatewayId'], pulumi.decodeString),
      provisioningState: pulumi.decodeEnumOptionalInput(
        map['provisioningState'],
        ProvisioningState.fromValue,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
