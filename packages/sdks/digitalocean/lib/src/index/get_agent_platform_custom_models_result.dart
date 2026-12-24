// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_custom_models_custom_model.dart';
import 'get_agent_platform_custom_models_filter.dart';
import 'get_agent_platform_custom_models_sort.dart';

/// Result data returned by getAgentPlatformCustomModels.
class const GetAgentPlatformCustomModelsResult({
  final List<GetAgentPlatformCustomModelsCustomModel>? customModels,
  final List<GetAgentPlatformCustomModelsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetAgentPlatformCustomModelsSort>? sorts,
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customModels': ?switch (customModels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformCustomModelsCustomModel,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformCustomModelsFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformCustomModelsSort,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customModels: pulumi.decodeOptional(
        map['customModels'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformCustomModelsCustomModel.fromMap,
        ),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformCustomModelsFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformCustomModelsSort.fromMap,
        ),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
