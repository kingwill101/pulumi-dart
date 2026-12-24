// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_intelligence_config_effective_intelligence_config.dart';
import 'get_control_project_intelligence_config_filter.dart';
import 'get_control_project_intelligence_config_trial_config.dart';

/// Result data returned by getControlProjectIntelligenceConfig.
class const GetControlProjectIntelligenceConfigResult({
  final String? editionConfig,
  final List<GetControlProjectIntelligenceConfigEffectiveIntelligenceConfig>?
  effectiveIntelligenceConfigs,
  final List<GetControlProjectIntelligenceConfigFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final List<GetControlProjectIntelligenceConfigTrialConfig>? trialConfigs,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'editionConfig': ?editionConfig,
      'effectiveIntelligenceConfigs': ?switch (effectiveIntelligenceConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetControlProjectIntelligenceConfigEffectiveIntelligenceConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetControlProjectIntelligenceConfigFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'trialConfigs': ?switch (trialConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetControlProjectIntelligenceConfigTrialConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      editionConfig: pulumi.decodeOptional(
        map['editionConfig'],
        pulumi.decodeString,
      ),
      effectiveIntelligenceConfigs: pulumi.decodeOptional(
        map['effectiveIntelligenceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceConfigEffectiveIntelligenceConfig
              .fromMap,
        ),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceConfigFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      trialConfigs: pulumi.decodeOptional(
        map['trialConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceConfigTrialConfig.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
