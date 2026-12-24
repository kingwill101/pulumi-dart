// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The BigQuery location for the input content.
class const GoogleCloudAiplatformV1beta1BigQuerySourceResponse({
  /// BigQuery URI to a table, up to 2000 characters long. Accepted forms: * BigQuery path. For example: `bq://projectId.bqDatasetId.bqTableId`.
  required final pulumi.Input<String> inputUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'inputUri': inputUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputUri: pulumi.decodeInput(map['inputUri'], pulumi.decodeString),
    );
  }
}
