// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rai_topic_properties.dart';

/// {@template pulumi_cognitiveservices_rai_topic_args_doc}
/// The set of arguments for RaiTopic.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_rai_topic_args_doc}
class const RaiTopicArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// Properties of Cognitive Services Rai Topic.
  final pulumi.Input<RaiTopicProperties?>? properties,

  /// The name of the Rai Topic associated with the Cognitive Services Account
  final pulumi.Input<String?>? raiTopicName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            RaiTopicProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'raiTopicName': ?raiTopicName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        RaiTopicProperties.fromMap,
      ),
      raiTopicName: pulumi.decodeOptionalInput(
        map['raiTopicName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
