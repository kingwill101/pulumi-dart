// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_models_filter.dart';
import 'get_agent_platform_models_model.dart';
import 'get_agent_platform_models_sort.dart';

/// Result data returned by getAgentPlatformModels.
class const GetAgentPlatformModelsResult({
  final List<GetAgentPlatformModelsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetAgentPlatformModelsModel>? models,
  final List<GetAgentPlatformModelsSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformModelsFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'models': ?switch (models) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformModelsModel,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformModelsSort,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformModelsFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      models: pulumi.decodeOptional(
        map['models'],
        (value) =>
            pulumi.decodeObjectList(value, GetAgentPlatformModelsModel.fromMap),
      ),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) =>
            pulumi.decodeObjectList(value, GetAgentPlatformModelsSort.fromMap),
      ),
    );
  }
}
