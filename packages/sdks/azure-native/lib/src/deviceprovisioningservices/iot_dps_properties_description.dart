// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iot_hub_definition_description.dart';
import 'ip_filter_rule.dart';
import 'private_endpoint_connection.dart';
import 'shared_access_signature_authorization_rule_access_rights_description.dart';

/// the service specific properties of a provisioning service, including keys, linked iot hubs, current state, and system generated properties such as hostname and idScope
class const IotDpsPropertiesDescription({
  /// Allocation policy to be used by this provisioning service.
  final pulumi.Input<dynamic>? allocationPolicy,

  /// List of authorization keys for a provisioning service.
  final pulumi.Input<
    List<SharedAccessSignatureAuthorizationRuleAccessRightsDescription>?
  >?
  authorizationPolicies,

  /// Optional.
  /// Indicates if the DPS instance has Data Residency enabled, removing the cross geo-pair disaster recovery.
  final pulumi.Input<bool?>? enableDataResidency,

  /// List of IoT hubs associated with this provisioning service.
  final pulumi.Input<List<IotHubDefinitionDescription>?>? iotHubs,

  /// The IP filter rules.
  final pulumi.Input<List<IpFilterRule>?>? ipFilterRules,

  /// Portal endpoint to enable CORS for this provisioning service.
  final pulumi.Input<String?>? portalOperationsHostName,

  /// Private endpoint connections created on this IotHub
  final pulumi.Input<List<PrivateEndpointConnection>?>?
  privateEndpointConnections,

  /// The ARM provisioning state of the provisioning service.
  final pulumi.Input<String?>? provisioningState,

  /// Whether requests from Public Network are allowed
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// Current state of the provisioning service.
  final pulumi.Input<dynamic>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationPolicy': ?allocationPolicy,
      'authorizationPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<SharedAccessSignatureAuthorizationRuleAccessRightsDescription>,
            List<Map<String, dynamic>>
          >(
            authorizationPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  SharedAccessSignatureAuthorizationRuleAccessRightsDescription,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableDataResidency': ?enableDataResidency,
      'iotHubs':
          ?pulumi.Input.mapOptionalInputValue<
            List<IotHubDefinitionDescription>,
            List<Map<String, dynamic>>
          >(
            iotHubs,
            (value) =>
                pulumi.Input.encodeList<
                  IotHubDefinitionDescription,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipFilterRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpFilterRule>,
            List<Map<String, dynamic>>
          >(
            ipFilterRules,
            (value) =>
                pulumi.Input.encodeList<IpFilterRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'portalOperationsHostName': ?portalOperationsHostName,
      'privateEndpointConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateEndpointConnection>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationPolicy: pulumi.decodeOptionalInput(
        map['allocationPolicy'],
        (value) => value,
      ),
      authorizationPolicies: pulumi.decodeOptionalInput(
        map['authorizationPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          SharedAccessSignatureAuthorizationRuleAccessRightsDescription.fromMap,
        ),
      ),
      enableDataResidency: pulumi.decodeOptionalInput(
        map['enableDataResidency'],
        pulumi.decodeBool,
      ),
      iotHubs: pulumi.decodeOptionalInput(
        map['iotHubs'],
        (value) =>
            pulumi.decodeObjectList(value, IotHubDefinitionDescription.fromMap),
      ),
      ipFilterRules: pulumi.decodeOptionalInput(
        map['ipFilterRules'],
        (value) => pulumi.decodeObjectList(value, IpFilterRule.fromMap),
      ),
      portalOperationsHostName: pulumi.decodeOptionalInput(
        map['portalOperationsHostName'],
        pulumi.decodeString,
      ),
      privateEndpointConnections: pulumi.decodeOptionalInput(
        map['privateEndpointConnections'],
        (value) =>
            pulumi.decodeObjectList(value, PrivateEndpointConnection.fromMap),
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
    );
  }
}
