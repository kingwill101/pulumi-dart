// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EntryLinkEntryReference({
  /// The relative resource name of the referenced Entry, of the form:
  /// projects/{project_id_or_number}/locations/{location_id}/entryGroups/{entry_group_id}/entries/{entry_id}
  required final pulumi.Input<String> name,

  /// The path in the Entry that is referenced in the Entry Link.
  /// Empty path denotes that the Entry itself is referenced in the Entry Link.
  final pulumi.Input<String?>? path,

  /// The reference type of the Entry.
  /// Possible values are: `SOURCE`, `TARGET`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'path': ?path, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
