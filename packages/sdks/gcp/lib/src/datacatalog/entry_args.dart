// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entry_gcs_fileset_spec.dart';

/// {@template pulumi_datacatalog_entry_entry_args_doc}
/// The set of arguments for Entry.
/// {@endtemplate}
/// {@macro pulumi_datacatalog_entry_entry_args_doc}
class const EntryArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Entry description, which can consist of several sentences or paragraphs that describe entry contents.
  final pulumi.Input<String?>? description,

  /// Display information such as title and description. A short name to identify the entry,
  /// for example, "Analytics Data - Jan 2011".
  final pulumi.Input<String?>? displayName,

  /// The name of the entry group this entry is in.
  required final pulumi.Input<String> entryGroup,

  /// The id of the entry to create.
  required final pulumi.Input<String> entryId,

  /// Specification that applies to a Cloud Storage fileset. This is only valid on entries of type FILESET.
  /// Structure is documented below.
  final pulumi.Input<EntryGcsFilesetSpec?>? gcsFilesetSpec,

  /// The resource this metadata entry refers to.
  /// For Google Cloud Platform resources, linkedResource is the full name of the resource.
  /// For example, the linkedResource for a table resource from BigQuery is:
  /// //bigquery.googleapis.com/projects/projectId/datasets/datasetId/tables/tableId
  /// Output only when Entry is of type in the EntryType enum. For entries with userSpecifiedType,
  /// this field is optional and defaults to an empty string.
  final pulumi.Input<String?>? linkedResource,

  /// Schema of the entry (e.g. BigQuery, GoogleSQL, Avro schema), as a json string. An entry might not have any schema
  /// attached to it. See
  /// https://cloud.google.com/data-catalog/docs/reference/rest/v1/projects.locations.entryGroups.entries#schema
  /// for what fields this schema can contain.
  final pulumi.Input<String?>? schema,

  /// The type of the entry. Only used for Entries with types in the EntryType enum.
  /// Currently, only FILESET enum value is allowed. All other entries created through Data Catalog must use userSpecifiedType.
  /// Possible values are: `FILESET`.
  final pulumi.Input<String?>? type,

  /// This field indicates the entry's source system that Data Catalog does not integrate with.
  /// userSpecifiedSystem strings must begin with a letter or underscore and can only contain letters, numbers,
  /// and underscores; are case insensitive; must be at least 1 character and at most 64 characters long.
  final pulumi.Input<String?>? userSpecifiedSystem,

  /// Entry type if it does not fit any of the input-allowed values listed in EntryType enum above.
  /// When creating an entry, users should check the enum values first, if nothing matches the entry
  /// to be created, then provide a custom value, for example "mySpecialType".
  /// userSpecifiedType strings must begin with a letter or underscore and can only contain letters,
  /// numbers, and underscores; are case insensitive; must be at least 1 character and at most 64 characters long.
  final pulumi.Input<String?>? userSpecifiedType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'entryGroup': entryGroup,
      'entryId': entryId,
      'gcsFilesetSpec':
          ?pulumi.Input.mapOptionalInputValue<
            EntryGcsFilesetSpec,
            Map<String, dynamic>
          >(gcsFilesetSpec, (value) => value.toMap()),
      'linkedResource': ?linkedResource,
      'schema': ?schema,
      'type': ?type,
      'userSpecifiedSystem': ?userSpecifiedSystem,
      'userSpecifiedType': ?userSpecifiedType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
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
      entryGroup: pulumi.decodeInput(map['entryGroup'], pulumi.decodeString),
      entryId: pulumi.decodeInput(map['entryId'], pulumi.decodeString),
      gcsFilesetSpec: pulumi.decodeOptionalObjectInput(
        map['gcsFilesetSpec'],
        EntryGcsFilesetSpec.fromMap,
      ),
      linkedResource: pulumi.decodeOptionalInput(
        map['linkedResource'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userSpecifiedSystem: pulumi.decodeOptionalInput(
        map['userSpecifiedSystem'],
        pulumi.decodeString,
      ),
      userSpecifiedType: pulumi.decodeOptionalInput(
        map['userSpecifiedType'],
        pulumi.decodeString,
      ),
    );
  }
}
