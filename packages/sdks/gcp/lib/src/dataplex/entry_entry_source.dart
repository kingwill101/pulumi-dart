// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entry_entry_source_ancestor.dart';

class const EntryEntrySource({
  /// Structure is documented below.
  final pulumi.Input<List<EntryEntrySourceAncestor>?>? ancestors,

  /// The time when the resource was created in the source system.
  final pulumi.Input<String?>? createTime,

  /// A description of the data resource. Maximum length is 2,000 characters.
  final pulumi.Input<String?>? description,

  /// A user-friendly display name. Maximum length is 500 characters.
  final pulumi.Input<String?>? displayName,

  /// User-defined labels. The maximum size of keys and values is 128 characters each.
  /// An object containing a list of "key": value pairs. Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  final pulumi.Input<Map<String, String>?>? labels,

  /// (Output)
  /// Location of the resource in the source system. You can search the entry by this location.
  /// By default, this should match the location of the entry group containing this entry.
  /// A different value allows capturing the source location for data external to Google Cloud.
  final pulumi.Input<String?>? location,

  /// The platform containing the source system. Maximum length is 64 characters.
  final pulumi.Input<String?>? platform,

  /// The name of the resource in the source system. Maximum length is 4,000 characters.
  final pulumi.Input<String?>? resource,

  /// The name of the source system. Maximum length is 64 characters.
  final pulumi.Input<String?>? system,

  /// The time when the resource was last updated in the source system.
  /// If the entry exists in the system and its EntrySource has updateTime populated,
  /// further updates to the EntrySource of the entry must provide incremental updates to its updateTime.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ancestors':
          ?pulumi.Input.mapOptionalInputValue<
            List<EntryEntrySourceAncestor>,
            List<Map<String, dynamic>>
          >(
            ancestors,
            (value) =>
                pulumi.Input.encodeList<
                  EntryEntrySourceAncestor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'labels': ?labels,
      'location': ?location,
      'platform': ?platform,
      'resource': ?resource,
      'system': ?system,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ancestors: pulumi.decodeOptionalInput(
        map['ancestors'],
        (value) =>
            pulumi.decodeObjectList(value, EntryEntrySourceAncestor.fromMap),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      platform: pulumi.decodeOptionalInput(
        map['platform'],
        pulumi.decodeString,
      ),
      resource: pulumi.decodeOptionalInput(
        map['resource'],
        pulumi.decodeString,
      ),
      system: pulumi.decodeOptionalInput(map['system'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
