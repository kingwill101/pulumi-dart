// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getNamespaceTopic.
class GetNamespaceTopicResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Event retention for the namespace topic expressed in days. The property default value is 1 day.
  /// Min event retention duration value is 1 day and max event retention duration value is 1 day.
  final int? eventRetentionInDays;

  /// Fully qualified identifier of the resource.
  final String? id;

  /// This determines the format that is expected for incoming events published to the topic.
  final String? inputSchema;

  /// Name of the resource.
  final String? name;

  /// Provisioning state of the namespace topic.
  final String? provisioningState;

  /// Publisher type of the namespace topic.
  final String? publisherType;

  /// The system metadata relating to the Event Grid resource.
  final SystemDataResponse? systemData;

  /// Type of the resource.
  final String? type;

  /// Creates a new [GetNamespaceTopicResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [eventRetentionInDays] Event retention for the namespace topic expressed in days. The property default value is 1 day.
  /// [id] Fully qualified identifier of the resource.
  /// [inputSchema] This determines the format that is expected for incoming events published to the topic.
  /// [name] Name of the resource.
  /// [provisioningState] Provisioning state of the namespace topic.
  /// [publisherType] Publisher type of the namespace topic.
  /// [systemData] The system metadata relating to the Event Grid resource.
  /// [type] Type of the resource.
  new({
    this.azureApiVersion,
    this.eventRetentionInDays,
    this.id,
    String? inputSchema,
    this.name,
    this.provisioningState,
    this.publisherType,
    this.systemData,
    this.type,
  }) : inputSchema = inputSchema ?? 'CloudEventSchemaV1_0';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'eventRetentionInDays': ?eventRetentionInDays,
      'id': ?id,
      'inputSchema': ?inputSchema,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'publisherType': ?publisherType,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      eventRetentionInDays: pulumi.decodeOptional(
        map['eventRetentionInDays'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inputSchema: pulumi.decodeOptional(
        map['inputSchema'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publisherType: pulumi.decodeOptional(
        map['publisherType'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
