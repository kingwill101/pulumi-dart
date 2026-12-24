// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parent element the current element is based on. Used for referencing/aligning, removal and replacement operations.
class const GoogleCloudDocumentaiV1DocumentProvenanceParent({
  /// The id of the parent provenance.
  final pulumi.Input<int?>? id,

  /// The index of the parent item in the corresponding item list (eg. list of entities, properties within entities, etc.) in the parent revision.
  final pulumi.Input<int?>? index,

  /// The index of the index into current revision's parent_ids list.
  final pulumi.Input<int?>? revision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'index': ?index, 'revision': ?revision};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeInt),
      index: pulumi.decodeOptionalInput(map['index'], pulumi.decodeInt),
      revision: pulumi.decodeOptionalInput(map['revision'], pulumi.decodeInt),
    );
  }
}
