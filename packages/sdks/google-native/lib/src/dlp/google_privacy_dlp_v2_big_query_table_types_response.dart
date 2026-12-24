// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The types of BigQuery tables supported by Cloud DLP.
class const GooglePrivacyDlpV2BigQueryTableTypesResponse({
  /// A set of BigQuery table types.
  required final pulumi.Input<List<String>> types,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'types': types};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      types: pulumi.decodeInput(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
