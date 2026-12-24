// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_to_device_properties.dart';
import 'event_hub_properties.dart';
import 'ip_filter_rule.dart';
import 'messaging_endpoint_properties.dart';
import 'network_rule_set_properties.dart';
import 'private_endpoint_connection.dart';
import 'routing_properties.dart';
import 'shared_access_signature_authorization_rule.dart';
import 'storage_endpoint_properties.dart';

/// The properties of an IoT hub.
class const IotHubProperties({
  /// List of allowed FQDNs(Fully Qualified Domain Name) for egress from Iot Hub.
  final pulumi.Input<List<String>?>? allowedFqdnList,

  /// The shared access policies you can use to secure a connection to the IoT hub.
  final pulumi.Input<List<SharedAccessSignatureAuthorizationRule>?>?
  authorizationPolicies,

  /// The IoT hub cloud-to-device messaging properties.
  final pulumi.Input<CloudToDeviceProperties?>? cloudToDevice,

  /// IoT hub comments.
  final pulumi.Input<String?>? comments,

  /// If true, all device(including Edge devices but excluding modules) scoped SAS keys cannot be used for authentication.
  final pulumi.Input<bool?>? disableDeviceSAS,

  /// If true, SAS tokens with Iot hub scoped SAS keys cannot be used for authentication.
  final pulumi.Input<bool?>? disableLocalAuth,

  /// If true, all module scoped SAS keys cannot be used for authentication.
  final pulumi.Input<bool?>? disableModuleSAS,

  /// This property when set to true, will enable data residency, thus, disabling disaster recovery.
  final pulumi.Input<bool?>? enableDataResidency,

  /// If True, file upload notifications are enabled.
  final pulumi.Input<bool?>? enableFileUploadNotifications,

  /// The Event Hub-compatible endpoint properties. The only possible keys to this dictionary is events. This key has to be present in the dictionary while making create or update calls for the IoT hub.
  final pulumi.Input<Map<String, EventHubProperties>?>? eventHubEndpoints,

  /// The capabilities and features enabled for the IoT hub.
  final pulumi.Input<dynamic>? features,

  /// The IP filter rules.
  final pulumi.Input<List<IpFilterRule>?>? ipFilterRules,

  /// The messaging endpoint properties for the file upload notification queue.
  final pulumi.Input<Map<String, MessagingEndpointProperties>?>?
  messagingEndpoints,

  /// Specifies the minimum TLS version to support for this hub. Can be set to "1.2" to have clients that use a TLS version below 1.2 to be rejected.
  final pulumi.Input<String?>? minTlsVersion,

  /// Network Rule Set Properties of IotHub
  final pulumi.Input<NetworkRuleSetProperties?>? networkRuleSets,

  /// Private endpoint connections created on this IotHub
  final pulumi.Input<List<PrivateEndpointConnection>?>?
  privateEndpointConnections,

  /// Whether requests from Public Network are allowed
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// If true, egress from IotHub will be restricted to only the allowed FQDNs that are configured via allowedFqdnList.
  final pulumi.Input<bool?>? restrictOutboundNetworkAccess,

  /// The routing related properties of the IoT hub. See: https://docs.microsoft.com/azure/iot-hub/iot-hub-devguide-messaging
  final pulumi.Input<RoutingProperties?>? routing,

  /// The list of Azure Storage endpoints where you can upload files. Currently you can configure only one Azure Storage account and that MUST have its key as $default. Specifying more than one storage account causes an error to be thrown. Not specifying a value for this property when the enableFileUploadNotifications property is set to True, causes an error to be thrown.
  final pulumi.Input<Map<String, StorageEndpointProperties>?>? storageEndpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedFqdnList': ?allowedFqdnList,
      'authorizationPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<SharedAccessSignatureAuthorizationRule>,
            List<Map<String, dynamic>>
          >(
            authorizationPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  SharedAccessSignatureAuthorizationRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cloudToDevice':
          ?pulumi.Input.mapOptionalInputValue<
            CloudToDeviceProperties,
            Map<String, dynamic>
          >(cloudToDevice, (value) => value.toMap()),
      'comments': ?comments,
      'disableDeviceSAS': ?disableDeviceSAS,
      'disableLocalAuth': ?disableLocalAuth,
      'disableModuleSAS': ?disableModuleSAS,
      'enableDataResidency': ?enableDataResidency,
      'enableFileUploadNotifications': ?enableFileUploadNotifications,
      'eventHubEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, EventHubProperties>,
            Map<String, Map<String, dynamic>>
          >(
            eventHubEndpoints,
            (value) =>
                pulumi.Input.encodeMapValues<
                  EventHubProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'features': ?features,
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
      'messagingEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, MessagingEndpointProperties>,
            Map<String, Map<String, dynamic>>
          >(
            messagingEndpoints,
            (value) =>
                pulumi.Input.encodeMapValues<
                  MessagingEndpointProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'minTlsVersion': ?minTlsVersion,
      'networkRuleSets':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkRuleSetProperties,
            Map<String, dynamic>
          >(networkRuleSets, (value) => value.toMap()),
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
      'publicNetworkAccess': ?publicNetworkAccess,
      'restrictOutboundNetworkAccess': ?restrictOutboundNetworkAccess,
      'routing':
          ?pulumi.Input.mapOptionalInputValue<
            RoutingProperties,
            Map<String, dynamic>
          >(routing, (value) => value.toMap()),
      'storageEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, StorageEndpointProperties>,
            Map<String, Map<String, dynamic>>
          >(
            storageEndpoints,
            (value) =>
                pulumi.Input.encodeMapValues<
                  StorageEndpointProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedFqdnList: pulumi.decodeOptionalInput(
        map['allowedFqdnList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authorizationPolicies: pulumi.decodeOptionalInput(
        map['authorizationPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          SharedAccessSignatureAuthorizationRule.fromMap,
        ),
      ),
      cloudToDevice: pulumi.decodeOptionalObjectInput(
        map['cloudToDevice'],
        CloudToDeviceProperties.fromMap,
      ),
      comments: pulumi.decodeOptionalInput(
        map['comments'],
        pulumi.decodeString,
      ),
      disableDeviceSAS: pulumi.decodeOptionalInput(
        map['disableDeviceSAS'],
        pulumi.decodeBool,
      ),
      disableLocalAuth: pulumi.decodeOptionalInput(
        map['disableLocalAuth'],
        pulumi.decodeBool,
      ),
      disableModuleSAS: pulumi.decodeOptionalInput(
        map['disableModuleSAS'],
        pulumi.decodeBool,
      ),
      enableDataResidency: pulumi.decodeOptionalInput(
        map['enableDataResidency'],
        pulumi.decodeBool,
      ),
      enableFileUploadNotifications: pulumi.decodeOptionalInput(
        map['enableFileUploadNotifications'],
        pulumi.decodeBool,
      ),
      eventHubEndpoints: pulumi.decodeOptionalInput(
        map['eventHubEndpoints'],
        (value) => pulumi.decodeObjectMap(value, EventHubProperties.fromMap),
      ),
      features: pulumi.decodeOptionalInput(map['features'], (value) => value),
      ipFilterRules: pulumi.decodeOptionalInput(
        map['ipFilterRules'],
        (value) => pulumi.decodeObjectList(value, IpFilterRule.fromMap),
      ),
      messagingEndpoints: pulumi.decodeOptionalInput(
        map['messagingEndpoints'],
        (value) =>
            pulumi.decodeObjectMap(value, MessagingEndpointProperties.fromMap),
      ),
      minTlsVersion: pulumi.decodeOptionalInput(
        map['minTlsVersion'],
        pulumi.decodeString,
      ),
      networkRuleSets: pulumi.decodeOptionalObjectInput(
        map['networkRuleSets'],
        NetworkRuleSetProperties.fromMap,
      ),
      privateEndpointConnections: pulumi.decodeOptionalInput(
        map['privateEndpointConnections'],
        (value) =>
            pulumi.decodeObjectList(value, PrivateEndpointConnection.fromMap),
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      restrictOutboundNetworkAccess: pulumi.decodeOptionalInput(
        map['restrictOutboundNetworkAccess'],
        pulumi.decodeBool,
      ),
      routing: pulumi.decodeOptionalObjectInput(
        map['routing'],
        RoutingProperties.fromMap,
      ),
      storageEndpoints: pulumi.decodeOptionalInput(
        map['storageEndpoints'],
        (value) =>
            pulumi.decodeObjectMap(value, StorageEndpointProperties.fromMap),
      ),
    );
  }
}
