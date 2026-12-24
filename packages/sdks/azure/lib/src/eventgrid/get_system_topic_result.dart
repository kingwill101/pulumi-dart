// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_system_topic_identity.dart';

/// Result data returned by getSystemTopic.
class const GetSystemTopicResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below, which contains the Managed Service Identity information for this Event Grid System Topic.
  final List<GetSystemTopicIdentity>? identities,
  final String? location,
  final String? metricArmResourceId,

  /// The Metric Resource ID of the Event Grid System Topic.
  final String? metricResourceId,
  final String? name,
  final String? resourceGroupName,
  final String? sourceArmResourceId,

  /// The ID of the Event Grid System Topic ARM Source.
  final String? sourceResourceId,

  /// A mapping of tags which are assigned to the Event Grid System Topic.
  final Map<String, String>? tags,

  /// The Topic Type of the Event Grid System Topic.
  final String? topicType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSystemTopicIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'metricArmResourceId': ?metricArmResourceId,
      'metricResourceId': ?metricResourceId,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'sourceArmResourceId': ?sourceArmResourceId,
      'sourceResourceId': ?sourceResourceId,
      'tags': ?tags,
      'topicType': ?topicType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) =>
            pulumi.decodeObjectList(value, GetSystemTopicIdentity.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      metricArmResourceId: pulumi.decodeOptional(
        map['metricArmResourceId'],
        pulumi.decodeString,
      ),
      metricResourceId: pulumi.decodeOptional(
        map['metricResourceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceArmResourceId: pulumi.decodeOptional(
        map['sourceArmResourceId'],
        pulumi.decodeString,
      ),
      sourceResourceId: pulumi.decodeOptional(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topicType: pulumi.decodeOptional(map['topicType'], pulumi.decodeString),
    );
  }
}
