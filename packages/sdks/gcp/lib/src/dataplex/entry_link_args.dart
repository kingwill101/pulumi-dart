// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entry_link_aspect.dart';
import 'entry_link_entry_reference.dart';

/// {@template pulumi_dataplex_entry_link_entry_link_args_doc}
/// The set of arguments for EntryLink.
/// {@endtemplate}
/// {@macro pulumi_dataplex_entry_link_entry_link_args_doc}
class const EntryLinkArgs({
  /// The Aspects attached to the Entry Link.
  /// Structure is documented below.
  final pulumi.Input<List<EntryLinkAspect>?>? aspects,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The id of the entry group this entry link is in.
  required final pulumi.Input<String> entryGroupId,

  /// The id of the entry link to create.
  required final pulumi.Input<String> entryLinkId,

  /// Relative resource name of the Entry Link Type used to create this Entry Link. For example:
  /// projects/dataplex-types/locations/global/entryLinkTypes/definition
  required final pulumi.Input<String> entryLinkType,

  /// Specifies the Entries referenced in the Entry Link. There should be exactly two entry references.
  /// Structure is documented below.
  required final pulumi.Input<List<EntryLinkEntryReference>> entryReferences,

  /// The location for the entry.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aspects':
          ?pulumi.Input.mapOptionalInputValue<
            List<EntryLinkAspect>,
            List<Map<String, dynamic>>
          >(
            aspects,
            (value) =>
                pulumi.Input.encodeList<EntryLinkAspect, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'deletionPolicy': ?deletionPolicy,
      'entryGroupId': entryGroupId,
      'entryLinkId': entryLinkId,
      'entryLinkType': entryLinkType,
      'entryReferences':
          pulumi.Input.mapInputValue<
            List<EntryLinkEntryReference>,
            List<Map<String, dynamic>>
          >(
            entryReferences,
            (value) =>
                pulumi.Input.encodeList<
                  EntryLinkEntryReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aspects: pulumi.decodeOptionalInput(
        map['aspects'],
        (value) => pulumi.decodeObjectList(value, EntryLinkAspect.fromMap),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      entryGroupId: pulumi.decodeInput(
        map['entryGroupId'],
        pulumi.decodeString,
      ),
      entryLinkId: pulumi.decodeInput(map['entryLinkId'], pulumi.decodeString),
      entryLinkType: pulumi.decodeInput(
        map['entryLinkType'],
        pulumi.decodeString,
      ),
      entryReferences: pulumi.decodeInput(
        map['entryReferences'],
        (value) =>
            pulumi.decodeObjectList(value, EntryLinkEntryReference.fromMap),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
