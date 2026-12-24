// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_type_info_response.dart';
import 'identity_info_response.dart';
import 'inbound_ip_rule_response.dart';
import 'json_input_schema_mapping_response.dart';
import 'private_endpoint_connection_response.dart';
import 'system_data_response.dart';

/// Result data returned by getTopic.
class GetTopicResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Data Residency Boundary of the resource.
  final String? dataResidencyBoundary;

  /// This boolean is used to enable or disable local auth. Default value is false. When the property is set to true, only AAD token will be used to authenticate if user is allowed to publish to the topic.
  final bool? disableLocalAuth;

  /// Endpoint for the topic.
  final String? endpoint;

  /// Event Type Information for the user topic. This information is provided by the publisher and can be used by the
  /// subscriber to view different types of events that are published.
  final EventTypeInfoResponse? eventTypeInfo;

  /// Fully qualified identifier of the resource.
  final String? id;

  /// Identity information for the resource.
  final IdentityInfoResponse? identity;

  /// This can be used to restrict traffic from specific IPs instead of all IPs. Note: These are considered only if PublicNetworkAccess is enabled.
  final List<InboundIpRuleResponse>? inboundIpRules;

  /// This determines the format that Event Grid should expect for incoming events published to the topic.
  final String? inputSchema;

  /// This enables publishing using custom event schemas. An InputSchemaMapping can be specified to map various properties of a source schema to various required properties of the EventGridEvent schema.
  final JsonInputSchemaMappingResponse? inputSchemaMapping;

  /// Location of the resource.
  final String? location;

  /// Metric resource id for the topic.
  final String? metricResourceId;

  /// Minimum TLS version of the publisher allowed to publish to this topic
  final String? minimumTlsVersionAllowed;

  /// Name of the resource.
  final String? name;

  /// List of private endpoint connections.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections;

  /// Provisioning state of the topic.
  final String? provisioningState;

  /// This determines if traffic is allowed over public network. By default it is enabled.
  /// You can further restrict to specific IPs by configuring &lt;seealso cref="P:Microsoft.Azure.Events.ResourceProvider.Common.Contracts.TopicProperties.InboundIpRules" /&gt;
  final String? publicNetworkAccess;

  /// The system metadata relating to the Event Grid resource.
  final SystemDataResponse? systemData;

  /// Tags of the resource.
  final Map<String, String>? tags;

  /// Type of the resource.
  final String? type;

  /// Creates a new [GetTopicResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [dataResidencyBoundary] Data Residency Boundary of the resource.
  /// [disableLocalAuth] This boolean is used to enable or disable local auth. Default value is false. When the property is set to true, only AAD token will be used to authenticate if user is allowed to publish to the topic.
  /// [endpoint] Endpoint for the topic.
  /// [eventTypeInfo] Event Type Information for the user topic. This information is provided by the publisher and can be used by the
  /// [id] Fully qualified identifier of the resource.
  /// [identity] Identity information for the resource.
  /// [inboundIpRules] This can be used to restrict traffic from specific IPs instead of all IPs. Note: These are considered only if PublicNetworkAccess is enabled.
  /// [inputSchema] This determines the format that Event Grid should expect for incoming events published to the topic.
  /// [inputSchemaMapping] This enables publishing using custom event schemas. An InputSchemaMapping can be specified to map various properties of a source schema to various required properties of the EventGridEvent schema.
  /// [location] Location of the resource.
  /// [metricResourceId] Metric resource id for the topic.
  /// [minimumTlsVersionAllowed] Minimum TLS version of the publisher allowed to publish to this topic
  /// [name] Name of the resource.
  /// [privateEndpointConnections] List of private endpoint connections.
  /// [provisioningState] Provisioning state of the topic.
  /// [publicNetworkAccess] This determines if traffic is allowed over public network. By default it is enabled.
  /// [systemData] The system metadata relating to the Event Grid resource.
  /// [tags] Tags of the resource.
  /// [type] Type of the resource.
  new({
    this.azureApiVersion,
    this.dataResidencyBoundary,
    bool? disableLocalAuth,
    this.endpoint,
    this.eventTypeInfo,
    this.id,
    this.identity,
    this.inboundIpRules,
    String? inputSchema,
    this.inputSchemaMapping,
    this.location,
    this.metricResourceId,
    this.minimumTlsVersionAllowed,
    this.name,
    this.privateEndpointConnections,
    this.provisioningState,
    String? publicNetworkAccess,
    this.systemData,
    this.tags,
    this.type,
  }) : disableLocalAuth = disableLocalAuth ?? false,
       inputSchema = inputSchema ?? 'EventGridSchema',
       publicNetworkAccess = publicNetworkAccess ?? 'Enabled';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dataResidencyBoundary': ?dataResidencyBoundary,
      'disableLocalAuth': ?disableLocalAuth,
      'endpoint': ?endpoint,
      'eventTypeInfo': ?eventTypeInfo?.toMap(),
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
      'inputSchema': ?inputSchema,
      'inputSchemaMapping': ?inputSchemaMapping?.toMap(),
      'location': ?location,
      'metricResourceId': ?metricResourceId,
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
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dataResidencyBoundary: pulumi.decodeOptional(
        map['dataResidencyBoundary'],
        pulumi.decodeString,
      ),
      disableLocalAuth: pulumi.decodeOptional(
        map['disableLocalAuth'],
        pulumi.decodeBool,
      ),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      eventTypeInfo: pulumi.decodeNullableObject(
        map['eventTypeInfo'],
        EventTypeInfoResponse.fromMap,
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
      inputSchema: pulumi.decodeOptional(
        map['inputSchema'],
        pulumi.decodeString,
      ),
      inputSchemaMapping: pulumi.decodeNullableObject(
        map['inputSchemaMapping'],
        JsonInputSchemaMappingResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      metricResourceId: pulumi.decodeOptional(
        map['metricResourceId'],
        pulumi.decodeString,
      ),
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
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
