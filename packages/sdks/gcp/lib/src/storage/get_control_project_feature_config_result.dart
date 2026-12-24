// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_feature_config_auto_annotate_config.dart';
import 'get_control_project_feature_config_filter.dart';

/// Result data returned by getControlProjectFeatureConfig.
class const GetControlProjectFeatureConfigResult({
  final List<GetControlProjectFeatureConfigAutoAnnotateConfig>?
  autoAnnotateConfigs,
  final String? createTime,
  final String? deletionPolicy,
  final String? description,
  final String? featureConfigId,
  final List<GetControlProjectFeatureConfigFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? project,
  final String? type,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoAnnotateConfigs': ?switch (autoAnnotateConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetControlProjectFeatureConfigAutoAnnotateConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'featureConfigId': ?featureConfigId,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetControlProjectFeatureConfigFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'project': ?project,
      'type': ?type,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoAnnotateConfigs: pulumi.decodeOptional(
        map['autoAnnotateConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectFeatureConfigAutoAnnotateConfig.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      featureConfigId: pulumi.decodeOptional(
        map['featureConfigId'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectFeatureConfigFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
