// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_models_filter.dart';
import 'get_gradientai_models_model.dart';
import 'get_gradientai_models_sort.dart';

/// Result data returned by getGradientaiModels.
class const GetGradientaiModelsResult({
  final List<GetGradientaiModelsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetGradientaiModelsModel>? models,
  final List<GetGradientaiModelsSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiModelsFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'models': ?switch (models) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiModelsModel,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiModelsSort,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiModelsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      models: pulumi.decodeOptional(
        map['models'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiModelsModel.fromMap),
      ),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiModelsSort.fromMap),
      ),
    );
  }
}
