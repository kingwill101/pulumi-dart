// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_custom_models_model_summary.dart';

/// Result data returned by getCustomModels.
class const GetCustomModelsResult({
  final String? id,

  /// Model summaries.
  final List<GetCustomModelsModelSummary>? modelSummaries,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'modelSummaries': ?switch (modelSummaries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCustomModelsModelSummary,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modelSummaries: pulumi.decodeOptional(
        map['modelSummaries'],
        (value) =>
            pulumi.decodeObjectList(value, GetCustomModelsModelSummary.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
