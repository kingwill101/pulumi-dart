// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reference_list_entry.dart';
import 'reference_list_scope_info.dart';

/// {@template pulumi_chronicle_reference_list_reference_list_args_doc}
/// The set of arguments for ReferenceList.
/// {@endtemplate}
/// {@macro pulumi_chronicle_reference_list_reference_list_args_doc}
class const ReferenceListArgs({
  /// Required. A user-provided description of the reference list.
  required final pulumi.Input<String> description,

  /// Required. The entries of the reference list.
  /// When listed, they are returned in the order that was specified at creation
  /// or update. The combined size of the values of the reference list may not
  /// exceed 6MB.
  /// This is returned only when the view is REFERENCE_LIST_VIEW_FULL.
  /// Structure is documented below.
  required final pulumi.Input<List<ReferenceListEntry>> entries,

  /// The unique identifier for the Chronicle instance, which is the same as the customer ID.
  required final pulumi.Input<String> instance,

  /// The location of the resource. This is the geographical region where the Chronicle instance resides, such as "us" or "europe-west2".
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Required. The ID to use for the reference list. This is also the display name for
  /// the reference list. It must satisfy the following requirements:
  /// - Starts with letter.
  /// - Contains only letters, numbers and underscore.
  /// - Has length &lt; 256.
  /// - Must be unique.
  required final pulumi.Input<String> referenceListId,

  /// ScopeInfo specifies the scope info of the reference list.
  /// Structure is documented below.
  final pulumi.Input<ReferenceListScopeInfo?>? scopeInfo,

  /// Possible values:
  /// REFERENCE_LIST_SYNTAX_TYPE_PLAIN_TEXT_STRING
  /// REFERENCE_LIST_SYNTAX_TYPE_REGEX
  /// REFERENCE_LIST_SYNTAX_TYPE_CIDR
  required final pulumi.Input<String> syntaxType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'entries':
          pulumi.Input.mapInputValue<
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
      'instance': instance,
      'location': location,
      'project': ?project,
      'referenceListId': referenceListId,
      'scopeInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ReferenceListScopeInfo,
            Map<String, dynamic>
          >(scopeInfo, (value) => value.toMap()),
      'syntaxType': syntaxType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      entries: pulumi.decodeInput(
        map['entries'],
        (value) => pulumi.decodeObjectList(value, ReferenceListEntry.fromMap),
      ),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      referenceListId: pulumi.decodeInput(
        map['referenceListId'],
        pulumi.decodeString,
      ),
      scopeInfo: pulumi.decodeOptionalObjectInput(
        map['scopeInfo'],
        ReferenceListScopeInfo.fromMap,
      ),
      syntaxType: pulumi.decodeInput(map['syntaxType'], pulumi.decodeString),
    );
  }
}
