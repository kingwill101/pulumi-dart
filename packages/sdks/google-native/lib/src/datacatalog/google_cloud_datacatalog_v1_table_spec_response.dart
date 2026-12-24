// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Normal BigQuery table specification.
class const GoogleCloudDatacatalogV1TableSpecResponse({
  /// If the table is date-sharded, that is, it matches the `[prefix]YYYYMMDD` name pattern, this field is the Data Catalog resource name of the date-sharded grouped entry. For example: `projects/{PROJECT_ID}/locations/{LOCATION}/entrygroups/{ENTRY_GROUP_ID}/entries/{ENTRY_ID}`. Otherwise, `grouped_entry` is empty.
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
