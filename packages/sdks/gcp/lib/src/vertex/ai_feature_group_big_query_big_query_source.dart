// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiFeatureGroupBigQueryBigQuerySource({
  /// BigQuery URI to a table, up to 2000 characters long. For example: `bq://projectId.bqDatasetId.bqTableId.`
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
