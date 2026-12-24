// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_list_topic.dart';

/// {@template pulumi_sesv2_contact_list_contact_list_args_doc}
/// The set of arguments for ContactList.
/// {@endtemplate}
/// {@macro pulumi_sesv2_contact_list_contact_list_args_doc}
class const ContactListArgs({
  /// Name of the contact list.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> contactListName,

  /// Description of what the contact list is about.
  final pulumi.Input<String?>? description,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags for the contact list. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Configuration block(s) with topic for the contact list. Detailed below.
  final pulumi.Input<List<ContactListTopic>?>? topics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactListName': contactListName,
      'description': ?description,
      'region': ?region,
      'tags': ?tags,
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
      contactListName: pulumi.decodeInput(
        map['contactListName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topics: pulumi.decodeOptionalInput(
        map['topics'],
        (value) => pulumi.decodeObjectList(value, ContactListTopic.fromMap),
      ),
    );
  }
}
