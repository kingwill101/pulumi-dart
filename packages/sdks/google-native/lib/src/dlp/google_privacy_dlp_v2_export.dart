// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_big_query_table.dart';

/// If set, the detailed data profiles will be persisted to the location of your choice whenever updated.
class const GooglePrivacyDlpV2Export({
  /// Store all table and column profiles in an existing table or a new table in an existing dataset. Each re-generation will result in a new row in BigQuery.
  final pulumi.Input<GooglePrivacyDlpV2BigQueryTable?>? profileTable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'profileTable':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2BigQueryTable,
            Map<String, dynamic>
          >(profileTable, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profileTable: pulumi.decodeOptionalObjectInput(
        map['profileTable'],
        GooglePrivacyDlpV2BigQueryTable.fromMap,
      ),
    );
  }
}
