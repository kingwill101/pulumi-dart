// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSystemTopic.
class const GetSystemTopicResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified identifier of the resource.
  final String? id,

  /// Identity information for the resource.
  final IdentityInfoResponse? identity,

  /// Location of the resource.
  final String? location,

  /// Metric resource id for the system topic.
  final String? metricResourceId,

  /// Name of the resource.
  final String? name,

  /// Provisioning state of the system topic.
  final String? provisioningState,

  /// Source for the system topic.
  final String? source,

  /// The system metadata relating to the Event Grid resource.
  final SystemDataResponse? systemData,

  /// Tags of the resource.
  final Map<String, String>? tags,

  /// TopicType for the system topic.
  final String? topicType,

  /// Type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'metricResourceId': ?metricResourceId,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'source': ?source,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'topicType': ?topicType,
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
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      metricResourceId: pulumi.decodeOptional(
        map['metricResourceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topicType: pulumi.decodeOptional(map['topicType'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
