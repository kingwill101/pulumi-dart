// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Normal BigQuery table spec.
class const GoogleCloudDatacatalogV1beta1TableSpecResponse({
  /// If the table is a dated shard, i.e., with name pattern `[prefix]YYYYMMDD`, `grouped_entry` is the Data Catalog resource name of the date sharded grouped entry, for example, `projects/{project_id}/locations/{location}/entrygroups/{entry_group_id}/entries/{entry_id}`. Otherwise, `grouped_entry` is empty.
  required final pulumi.Input<String> groupedEntry,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupedEntry': groupedEntry};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupedEntry: pulumi.decodeInput(
        map['groupedEntry'],
        pulumi.decodeString,
      ),
    );
  }
}
