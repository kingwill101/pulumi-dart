// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_list_topic.dart';

/// Input properties used for looking up and filtering ContactList resources.
class const ContactListState({
  /// ARN of the contact list.
  final pulumi.Input<String?>? arn,

  /// Name of the contact list.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? contactListName,

  /// Timestamp noting when the contact list was created in ISO 8601 format.
  final pulumi.Input<String?>? createdTimestamp,

  /// Description of what the contact list is about.
  final pulumi.Input<String?>? description,

  /// Timestamp noting the last time the contact list was updated in ISO 8601 format.
  final pulumi.Input<String?>? lastUpdatedTimestamp,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags for the contact list. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration block(s) with topic for the contact list. Detailed below.
  final pulumi.Input<List<ContactListTopic>?>? topics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'contactListName': ?contactListName,
      'createdTimestamp': ?createdTimestamp,
      'description': ?description,
      'lastUpdatedTimestamp': ?lastUpdatedTimestamp,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'topics':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContactListTopic>,
            List<Map<String, dynamic>>
          >(
            topics,
            (value) =>
                pulumi.Input.encodeList<ContactListTopic, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      contactListName: pulumi.decodeOptionalInput(
        map['contactListName'],
        pulumi.decodeString,
      ),
      createdTimestamp: pulumi.decodeOptionalInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      lastUpdatedTimestamp: pulumi.decodeOptionalInput(
        map['lastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topics: pulumi.decodeOptionalInput(
        map['topics'],
        (value) => pulumi.decodeObjectList(value, ContactListTopic.fromMap),
      ),
    );
  }
}
