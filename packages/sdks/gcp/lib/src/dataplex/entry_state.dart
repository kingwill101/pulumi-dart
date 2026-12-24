// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entry_aspect.dart';
import 'entry_entry_source.dart';

/// Input properties used for looking up and filtering Entry resources.
class const EntryState({
  /// The aspects that are attached to the entry.
  /// Structure is documented below.
  final pulumi.Input<List<EntryAspect>?>? aspects,

  /// The time when the Entry was created in Dataplex.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The entry group id of the entry group the entry will be created in.
  final pulumi.Input<String?>? entryGroupId,

  /// The entry id of the entry.
  final pulumi.Input<String?>? entryId,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<EntryEntrySource?>? entrySource,

  /// The relative resource name of the entry type that was used to create this entry, in the format projects/{project_number}/locations/{locationId}/entryTypes/{entryTypeId}.
  final pulumi.Input<String?>? entryType,

  /// A name for the entry that can be referenced by an external system. For more information, see https://cloud.google.com/dataplex/docs/fully-qualified-names.
  /// The maximum size of the field is 4000 characters.
  final pulumi.Input<String?>? fullyQualifiedName,

  /// The location where entry will be created.
  final pulumi.Input<String?>? location,

  /// The relative resource name of the entry, in the format projects/{project_number}/locations/{locationId}/entryGroups/{entryGroupId}/entries/{entryId}.
  final pulumi.Input<String?>? name,

  /// The resource name of the parent entry, in the format projects/{project_number}/locations/{locationId}/entryGroups/{entryGroupId}/entries/{entryId}.
  final pulumi.Input<String?>? parentEntry,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The time when the entry was last updated in Dataplex.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aspects':
          ?pulumi.Input.mapOptionalInputValue<
            List<EntryAspect>,
            List<Map<String, dynamic>>
          >(
            aspects,
            (value) =>
                pulumi.Input.encodeList<EntryAspect, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'entryGroupId': ?entryGroupId,
      'entryId': ?entryId,
      'entrySource':
          ?pulumi.Input.mapOptionalInputValue<
            EntryEntrySource,
            Map<String, dynamic>
          >(entrySource, (value) => value.toMap()),
      'entryType': ?entryType,
      'fullyQualifiedName': ?fullyQualifiedName,
      'location': ?location,
      'name': ?name,
      'parentEntry': ?parentEntry,
      'project': ?project,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aspects: pulumi.decodeOptionalInput(
        map['aspects'],
        (value) => pulumi.decodeObjectList(value, EntryAspect.fromMap),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      entryGroupId: pulumi.decodeOptionalInput(
        map['entryGroupId'],
        pulumi.decodeString,
      ),
      entryId: pulumi.decodeOptionalInput(map['entryId'], pulumi.decodeString),
      entrySource: pulumi.decodeOptionalObjectInput(
        map['entrySource'],
        EntryEntrySource.fromMap,
      ),
      entryType: pulumi.decodeOptionalInput(
        map['entryType'],
        pulumi.decodeString,
      ),
      fullyQualifiedName: pulumi.decodeOptionalInput(
        map['fullyQualifiedName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parentEntry: pulumi.decodeOptionalInput(
        map['parentEntry'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
