// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_folder_intelligence_config_effective_intelligence_config.dart';
import 'get_control_folder_intelligence_config_filter.dart';
import 'get_control_folder_intelligence_config_trial_config.dart';

/// Result data returned by getControlFolderIntelligenceConfig.
class const GetControlFolderIntelligenceConfigResult({
  final String? editionConfig,
  final List<GetControlFolderIntelligenceConfigEffectiveIntelligenceConfig>?
  effectiveIntelligenceConfigs,
  final List<GetControlFolderIntelligenceConfigFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final List<GetControlFolderIntelligenceConfigTrialConfig>? trialConfigs,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'editionConfig': ?editionConfig,
      'effectiveIntelligenceConfigs': ?switch (effectiveIntelligenceConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetControlFolderIntelligenceConfigEffectiveIntelligenceConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetControlFolderIntelligenceConfigFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'trialConfigs': ?switch (trialConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetControlFolderIntelligenceConfigTrialConfig,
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
          GetControlFolderIntelligenceConfigEffectiveIntelligenceConfig.fromMap,
        ),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlFolderIntelligenceConfigFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      trialConfigs: pulumi.decodeOptional(
        map['trialConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlFolderIntelligenceConfigTrialConfig.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
