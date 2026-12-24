// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EntryBigqueryTableSpecTableSpec({
  /// (Output)
  /// If the table is a dated shard, i.e., with name pattern [prefix]YYYYMMDD, groupedEntry is the
  /// Data Catalog resource name of the date sharded grouped entry, for example,
  /// projects/{project_id}/locations/{location}/entrygroups/{entryGroupId}/entries/{entryId}.
  /// Otherwise, groupedEntry is empty.
  final pulumi.Input<String?>? groupedEntry,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupedEntry': ?groupedEntry};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupedEntry: pulumi.decodeOptionalInput(
        map['groupedEntry'],
        pulumi.decodeString,
      ),
    );
  }
}
