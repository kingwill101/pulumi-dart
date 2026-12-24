// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_info_response.dart';
import 'inbound_ip_rule_response.dart';
import 'namespace_sku_response.dart';
import 'private_endpoint_connection_response.dart';
import 'system_data_response.dart';
import 'topic_spaces_configuration_response.dart';
import 'topics_configuration_response.dart';

/// Result data returned by getNamespace.
class const GetNamespaceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified identifier of the resource.
  final String? id,

  /// Identity information for the Namespace resource.
  final IdentityInfoResponse? identity,

  /// This can be used to restrict traffic from specific IPs instead of all IPs. Note: These are considered only if PublicNetworkAccess is enabled.
  final List<InboundIpRuleResponse>? inboundIpRules,

  /// This is an optional property and it allows the user to specify if the namespace resource supports zone-redundancy capability or not. If this
  /// property is not specified explicitly by the user, its default value depends on the following conditions:
  /// a. For Availability Zones enabled regions - The default property value would be true.
  /// b. For non-Availability Zones enabled regions - The default property value would be false.
  /// Once specified, this property cannot be updated.
  final bool? isZoneRedundant,

  /// Location of the resource.
  final String? location,

  /// Minimum TLS version of the publisher allowed to publish to this namespace. Only TLS version 1.2 is supported.
  final String? minimumTlsVersionAllowed,

  /// Name of the resource.
  final String? name,

  /// List of private endpoint connections.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections,

  /// Provisioning state of the namespace resource.
  final String? provisioningState,

  /// This determines if traffic is allowed over public network. By default it is enabled.
  /// You can further restrict to specific IPs by configuring &lt;seealso cref="P:Microsoft.Azure.Events.ResourceProvider.Common.Contracts.PubSub.NamespaceProperties.InboundIpRules" /&gt;
  final String? publicNetworkAccess,

  /// Represents available Sku pricing tiers.
  final NamespaceSkuResponse? sku,

  /// The system metadata relating to the Event Grid resource.
  final SystemDataResponse? systemData,

  /// Tags of the resource.
  final Map<String, String>? tags,

  /// Topic spaces configuration information for the namespace resource
  final TopicSpacesConfigurationResponse? topicSpacesConfiguration,

  /// Topics configuration information for the namespace resource
  final TopicsConfigurationResponse? topicsConfiguration,

  /// Type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'inboundIpRules': ?switch (inboundIpRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<InboundIpRuleResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'isZoneRedundant': ?isZoneRedundant,
      'location': ?location,
      'minimumTlsVersionAllowed': ?minimumTlsVersionAllowed,
      'name': ?name,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'topicSpacesConfiguration': ?topicSpacesConfiguration?.toMap(),
      'topicsConfiguration': ?topicsConfiguration?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityInfoResponse.fromMap,
      ),
      inboundIpRules: pulumi.decodeOptional(
        map['inboundIpRules'],
        (value) =>
            pulumi.decodeObjectList(value, InboundIpRuleResponse.fromMap),
      ),
      isZoneRedundant: pulumi.decodeOptional(
        map['isZoneRedundant'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      minimumTlsVersionAllowed: pulumi.decodeOptional(
        map['minimumTlsVersionAllowed'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        NamespaceSkuResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topicSpacesConfiguration: pulumi.decodeNullableObject(
        map['topicSpacesConfiguration'],
        TopicSpacesConfigurationResponse.fromMap,
      ),
      topicsConfiguration: pulumi.decodeNullableObject(
        map['topicsConfiguration'],
        TopicsConfigurationResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
