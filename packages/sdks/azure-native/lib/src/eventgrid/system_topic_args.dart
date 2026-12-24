// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_info.dart';

/// {@template pulumi_eventgrid_system_topic_args_doc}
/// The set of arguments for SystemTopic.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_system_topic_args_doc}
class const SystemTopicArgs({
  /// Identity information for the resource.
  final pulumi.Input<IdentityInfo?>? identity,

  /// Location of the resource.
  final pulumi.Input<String?>? location,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// Source for the system topic.
  final pulumi.Input<String?>? source,

  /// Name of the system topic.
  final pulumi.Input<String?>? systemTopicName,

  /// Tags of the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// TopicType for the system topic.
  final pulumi.Input<String?>? topicType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityInfo,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'source': ?source,
      'systemTopicName': ?systemTopicName,
      'tags': ?tags,
      'topicType': ?topicType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        IdentityInfo.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      systemTopicName: pulumi.decodeOptionalInput(
        map['systemTopicName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topicType: pulumi.decodeOptionalInput(
        map['topicType'],
        pulumi.decodeString,
      ),
    );
  }
}
