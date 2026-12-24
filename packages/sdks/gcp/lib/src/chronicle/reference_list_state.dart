// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reference_list_entry.dart';
import 'reference_list_scope_info.dart';

/// Input properties used for looking up and filtering ReferenceList resources.
class const ReferenceListState({
  /// Required. A user-provided description of the reference list.
  final pulumi.Input<String?>? description,

  /// Output only. The unique display name of the reference list.
  final pulumi.Input<String?>? displayName,

  /// Required. The entries of the reference list.
  /// When listed, they are returned in the order that was specified at creation
  /// or update. The combined size of the values of the reference list may not
  /// exceed 6MB.
  /// This is returned only when the view is REFERENCE_LIST_VIEW_FULL.
  /// Structure is documented below.
  final pulumi.Input<List<ReferenceListEntry>?>? entries,

  /// The unique identifier for the Chronicle instance, which is the same as the customer ID.
  final pulumi.Input<String?>? instance,

  /// The location of the resource. This is the geographical region where the Chronicle instance resides, such as "us" or "europe-west2".
  final pulumi.Input<String?>? location,

  /// Output only. The resource name of the reference list.
  /// Format:
  /// projects/{project}/locations/{location}/instances/{instance}/referenceLists/{reference_list}
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Required. The ID to use for the reference list. This is also the display name for
  /// the reference list. It must satisfy the following requirements:
  /// - Starts with letter.
  /// - Contains only letters, numbers and underscore.
  /// - Has length &lt; 256.
  /// - Must be unique.
  final pulumi.Input<String?>? referenceListId,

  /// Output only. The timestamp when the reference list was last updated.
  final pulumi.Input<String?>? revisionCreateTime,

  /// Output only. The count of self-authored rules using the reference list.
  final pulumi.Input<int?>? ruleAssociationsCount,

  /// Output only. The resource names for the associated self-authored Rules that use this
  /// reference list.
  /// This is returned only when the view is REFERENCE_LIST_VIEW_FULL.
  final pulumi.Input<List<String>?>? rules,

  /// ScopeInfo specifies the scope info of the reference list.
  /// Structure is documented below.
  final pulumi.Input<ReferenceListScopeInfo?>? scopeInfo,

  /// Possible values:
  /// REFERENCE_LIST_SYNTAX_TYPE_PLAIN_TEXT_STRING
  /// REFERENCE_LIST_SYNTAX_TYPE_REGEX
  /// REFERENCE_LIST_SYNTAX_TYPE_CIDR
  final pulumi.Input<String?>? syntaxType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'entries':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReferenceListEntry>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  ReferenceListEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instance': ?instance,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'referenceListId': ?referenceListId,
      'revisionCreateTime': ?revisionCreateTime,
      'ruleAssociationsCount': ?ruleAssociationsCount,
      'rules': ?rules,
      'scopeInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ReferenceListScopeInfo,
            Map<String, dynamic>
          >(scopeInfo, (value) => value.toMap()),
      'syntaxType': ?syntaxType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      entries: pulumi.decodeOptionalInput(
        map['entries'],
        (value) => pulumi.decodeObjectList(value, ReferenceListEntry.fromMap),
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      referenceListId: pulumi.decodeOptionalInput(
        map['referenceListId'],
        pulumi.decodeString,
      ),
      revisionCreateTime: pulumi.decodeOptionalInput(
        map['revisionCreateTime'],
        pulumi.decodeString,
      ),
      ruleAssociationsCount: pulumi.decodeOptionalInput(
        map['ruleAssociationsCount'],
        pulumi.decodeInt,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scopeInfo: pulumi.decodeOptionalObjectInput(
        map['scopeInfo'],
        ReferenceListScopeInfo.fromMap,
      ),
      syntaxType: pulumi.decodeOptionalInput(
        map['syntaxType'],
        pulumi.decodeString,
      ),
    );
  }
}
