// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_info.dart';
import 'inbound_ip_rule.dart';
import 'namespace_sku.dart';
import 'private_endpoint_connection.dart';
import 'topic_spaces_configuration.dart';
import 'topics_configuration.dart';

/// {@template pulumi_eventgrid_namespace_args_doc}
/// The set of arguments for Namespace.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_namespace_args_doc}
class const NamespaceArgs({
  /// Identity information for the Namespace resource.
  final pulumi.Input<IdentityInfo?>? identity,

  /// This can be used to restrict traffic from specific IPs instead of all IPs. Note: These are considered only if PublicNetworkAccess is enabled.
  final pulumi.Input<List<InboundIpRule>?>? inboundIpRules,

  /// This is an optional property and it allows the user to specify if the namespace resource supports zone-redundancy capability or not. If this
  /// property is not specified explicitly by the user, its default value depends on the following conditions:
  /// a. For Availability Zones enabled regions - The default property value would be true.
  /// b. For non-Availability Zones enabled regions - The default property value would be false.
  /// Once specified, this property cannot be updated.
  final pulumi.Input<bool?>? isZoneRedundant,

  /// Location of the resource.
  final pulumi.Input<String?>? location,

  /// Minimum TLS version of the publisher allowed to publish to this namespace. Only TLS version 1.2 is supported.
  final pulumi.Input<dynamic>? minimumTlsVersionAllowed,

  /// Name of the namespace.
  final pulumi.Input<String?>? namespaceName,

  /// List of private endpoint connections.
  final pulumi.Input<List<PrivateEndpointConnection>?>?
  privateEndpointConnections,

  /// This determines if traffic is allowed over public network. By default it is enabled.
  /// You can further restrict to specific IPs by configuring &lt;seealso cref="P:Microsoft.Azure.Events.ResourceProvider.Common.Contracts.PubSub.NamespaceProperties.InboundIpRules" /&gt;
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// Represents available Sku pricing tiers.
  final pulumi.Input<NamespaceSku?>? sku,

  /// Tags of the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Topic spaces configuration information for the namespace resource
  final pulumi.Input<TopicSpacesConfiguration?>? topicSpacesConfiguration,

  /// Topics configuration information for the namespace resource
  final pulumi.Input<TopicsConfiguration?>? topicsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityInfo,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'inboundIpRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<InboundIpRule>,
            List<Map<String, dynamic>>
          >(
            inboundIpRules,
            (value) =>
                pulumi.Input.encodeList<InboundIpRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'isZoneRedundant': ?isZoneRedundant,
      'location': ?location,
      'minimumTlsVersionAllowed': ?minimumTlsVersionAllowed,
      'namespaceName': ?namespaceName,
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
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            NamespaceSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
      'topicSpacesConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TopicSpacesConfiguration,
            Map<String, dynamic>
          >(topicSpacesConfiguration, (value) => value.toMap()),
      'topicsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TopicsConfiguration,
            Map<String, dynamic>
          >(topicsConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        IdentityInfo.fromMap,
      ),
      inboundIpRules: pulumi.decodeOptionalInput(
        map['inboundIpRules'],
        (value) => pulumi.decodeObjectList(value, InboundIpRule.fromMap),
      ),
      isZoneRedundant: pulumi.decodeOptionalInput(
        map['isZoneRedundant'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      minimumTlsVersionAllowed: pulumi.decodeOptionalInput(
        map['minimumTlsVersionAllowed'],
        (value) => value,
      ),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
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
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], NamespaceSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topicSpacesConfiguration: pulumi.decodeOptionalObjectInput(
        map['topicSpacesConfiguration'],
        TopicSpacesConfiguration.fromMap,
      ),
      topicsConfiguration: pulumi.decodeOptionalObjectInput(
        map['topicsConfiguration'],
        TopicsConfiguration.fromMap,
      ),
    );
  }
}
