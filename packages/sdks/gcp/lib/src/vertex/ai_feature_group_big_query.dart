// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_feature_group_big_query_big_query_source.dart';

class const AiFeatureGroupBigQuery({
  /// The BigQuery source URI that points to either a BigQuery Table or View.
  /// Structure is documented below.
  required final pulumi.Input<AiFeatureGroupBigQueryBigQuerySource>
  bigQuerySource,

  /// Columns to construct entityId / row keys. If not provided defaults to entityId.
  final pulumi.Input<List<String>?>? entityIdColumns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigQuerySource':
          pulumi.Input.mapInputValue<
            AiFeatureGroupBigQueryBigQuerySource,
            Map<String, dynamic>
          >(bigQuerySource, (value) => value.toMap()),
      'entityIdColumns': ?entityIdColumns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigQuerySource: pulumi.decodeObjectInput(
        map['bigQuerySource'],
        AiFeatureGroupBigQueryBigQuerySource.fromMap,
      ),
      entityIdColumns: pulumi.decodeOptionalInput(
        map['entityIdColumns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
