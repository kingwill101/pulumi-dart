// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iot_hub_definition_description_response.dart';
import 'ip_filter_rule_response.dart';
import 'private_endpoint_connection_response.dart';
import 'shared_access_signature_authorization_rule_access_rights_description_response.dart';

/// the service specific properties of a provisioning service, including keys, linked iot hubs, current state, and system generated properties such as hostname and idScope
class const IotDpsPropertiesDescriptionResponse({
  /// Allocation policy to be used by this provisioning service.
  final pulumi.Input<String?>? allocationPolicy,

  /// List of authorization keys for a provisioning service.
  final pulumi.Input<
    List<SharedAccessSignatureAuthorizationRuleAccessRightsDescriptionResponse>?
  >?
  authorizationPolicies,

  /// Device endpoint for this provisioning service.
  required final pulumi.Input<String> deviceProvisioningHostName,

  /// Optional.
  /// Indicates if the DPS instance has Data Residency enabled, removing the cross geo-pair disaster recovery.
  final pulumi.Input<bool?>? enableDataResidency,

  /// Unique identifier of this provisioning service.
  required final pulumi.Input<String> idScope,

  /// List of IoT hubs associated with this provisioning service.
  final pulumi.Input<List<IotHubDefinitionDescriptionResponse>?>? iotHubs,

  /// The IP filter rules.
  final pulumi.Input<List<IpFilterRuleResponse>?>? ipFilterRules,

  /// Portal endpoint to enable CORS for this provisioning service.
  final pulumi.Input<String?>? portalOperationsHostName,

  /// Private endpoint connections created on this IotHub
  final pulumi.Input<List<PrivateEndpointConnectionResponse>?>?
  privateEndpointConnections,

  /// The ARM provisioning state of the provisioning service.
  final pulumi.Input<String?>? provisioningState,

  /// Whether requests from Public Network are allowed
  final pulumi.Input<String?>? publicNetworkAccess,

  /// Service endpoint for provisioning service.
  required final pulumi.Input<String> serviceOperationsHostName,

  /// Current state of the provisioning service.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationPolicy': ?allocationPolicy,
      'authorizationPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              SharedAccessSignatureAuthorizationRuleAccessRightsDescriptionResponse
            >,
            List<Map<String, dynamic>>
          >(
            authorizationPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  SharedAccessSignatureAuthorizationRuleAccessRightsDescriptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deviceProvisioningHostName': deviceProvisioningHostName,
      'enableDataResidency': ?enableDataResidency,
      'idScope': idScope,
      'iotHubs':
          ?pulumi.Input.mapOptionalInputValue<
            List<IotHubDefinitionDescriptionResponse>,
            List<Map<String, dynamic>>
          >(
            iotHubs,
            (value) =>
                pulumi.Input.encodeList<
                  IotHubDefinitionDescriptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipFilterRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpFilterRuleResponse>,
            List<Map<String, dynamic>>
          >(
            ipFilterRules,
            (value) =>
                pulumi.Input.encodeList<
                  IpFilterRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'portalOperationsHostName': ?portalOperationsHostName,
      'privateEndpointConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateEndpointConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'serviceOperationsHostName': serviceOperationsHostName,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationPolicy: pulumi.decodeOptionalInput(
        map['allocationPolicy'],
        pulumi.decodeString,
      ),
      authorizationPolicies: pulumi.decodeOptionalInput(
        map['authorizationPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          SharedAccessSignatureAuthorizationRuleAccessRightsDescriptionResponse
              .fromMap,
        ),
      ),
      deviceProvisioningHostName: pulumi.decodeInput(
        map['deviceProvisioningHostName'],
        pulumi.decodeString,
      ),
      enableDataResidency: pulumi.decodeOptionalInput(
        map['enableDataResidency'],
        pulumi.decodeBool,
      ),
      idScope: pulumi.decodeInput(map['idScope'], pulumi.decodeString),
      iotHubs: pulumi.decodeOptionalInput(
        map['iotHubs'],
        (value) => pulumi.decodeObjectList(
          value,
          IotHubDefinitionDescriptionResponse.fromMap,
        ),
      ),
      ipFilterRules: pulumi.decodeOptionalInput(
        map['ipFilterRules'],
        (value) => pulumi.decodeObjectList(value, IpFilterRuleResponse.fromMap),
      ),
      portalOperationsHostName: pulumi.decodeOptionalInput(
        map['portalOperationsHostName'],
        pulumi.decodeString,
      ),
      privateEndpointConnections: pulumi.decodeOptionalInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      serviceOperationsHostName: pulumi.decodeInput(
        map['serviceOperationsHostName'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
