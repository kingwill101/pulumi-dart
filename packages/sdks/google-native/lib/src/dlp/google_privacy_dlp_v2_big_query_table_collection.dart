// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_big_query_regexes.dart';

/// Specifies a collection of BigQuery tables. Used for Discovery.
class const GooglePrivacyDlpV2BigQueryTableCollection({
  /// A collection of regular expressions to match a BigQuery table against.
  final pulumi.Input<GooglePrivacyDlpV2BigQueryRegexes?>? includeRegexes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeRegexes':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2BigQueryRegexes,
            Map<String, dynamic>
          >(includeRegexes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeRegexes: pulumi.decodeOptionalObjectInput(
        map['includeRegexes'],
        GooglePrivacyDlpV2BigQueryRegexes.fromMap,
      ),
    );
  }
}
