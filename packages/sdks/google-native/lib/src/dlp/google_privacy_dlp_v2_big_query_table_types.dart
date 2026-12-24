// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_big_query_table_types_types_item.dart';

/// The types of BigQuery tables supported by Cloud DLP.
class const GooglePrivacyDlpV2BigQueryTableTypes({
  /// A set of BigQuery table types.
  final pulumi.Input<List<GooglePrivacyDlpV2BigQueryTableTypesTypesItem>?>?
  types,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'types':
          ?pulumi.Input.mapOptionalInputValue<
            List<GooglePrivacyDlpV2BigQueryTableTypesTypesItem>,
            List<String>
          >(
            types,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2BigQueryTableTypesTypesItem,
                  String
                >(value, (value) => value.wireValue),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      types: pulumi.decodeOptionalInput(
        map['types'],
        (value) => pulumi.decodeEnumList(
          value,
          GooglePrivacyDlpV2BigQueryTableTypesTypesItem.fromValue,
        ),
      ),
    );
  }
}
