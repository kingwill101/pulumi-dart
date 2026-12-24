// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parent element the current element is based on. Used for referencing/aligning, removal and replacement operations.
class const GoogleCloudDocumentaiV1DocumentProvenanceParentResponse({
  /// The index of the parent item in the corresponding item list (eg. list of entities, properties within entities, etc.) in the parent revision.
  required final pulumi.Input<int> index,

  /// The index of the index into current revision's parent_ids list.
  required final pulumi.Input<int> revision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'index': index, 'revision': revision};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      index: pulumi.decodeInput(map['index'], pulumi.decodeInt),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeInt),
    );
  }
}
