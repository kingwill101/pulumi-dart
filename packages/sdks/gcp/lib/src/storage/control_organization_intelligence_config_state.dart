// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'control_organization_intelligence_config_effective_intelligence_config.dart';
import 'control_organization_intelligence_config_filter.dart';
import 'control_organization_intelligence_config_trial_config.dart';

/// Input properties used for looking up and filtering ControlOrganizationIntelligenceConfig resources.
class const ControlOrganizationIntelligenceConfigState({
  /// Edition configuration of the Storage Intelligence resource. Valid values are INHERIT, DISABLED, TRIAL and STANDARD.
  final pulumi.Input<String?>? editionConfig,

  /// The Intelligence config that is effective for the resource.
  /// Structure is documented below.
  final pulumi.Input<
    List<ControlOrganizationIntelligenceConfigEffectiveIntelligenceConfig>?
  >?
  effectiveIntelligenceConfigs,

  /// Filter over location and bucket using include or exclude semantics. Resources that match the include or exclude filter are exclusively included or excluded from the Storage Intelligence plan.
  /// Structure is documented below.
  final pulumi.Input<ControlOrganizationIntelligenceConfigFilter?>? filter,

  /// Identifier of the GCP Organization. For GCP org, this field should be organization number.
  final pulumi.Input<String?>? name,

  /// The trial configuration of the Storage Intelligence resource.
  /// Structure is documented below.
  final pulumi.Input<List<ControlOrganizationIntelligenceConfigTrialConfig>?>?
  trialConfigs,

  /// The time at which the Storage Intelligence Config resource is last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'editionConfig': ?editionConfig,
      'effectiveIntelligenceConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ControlOrganizationIntelligenceConfigEffectiveIntelligenceConfig
            >,
            List<Map<String, dynamic>>
          >(
            effectiveIntelligenceConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ControlOrganizationIntelligenceConfigEffectiveIntelligenceConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            ControlOrganizationIntelligenceConfigFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'name': ?name,
      'trialConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ControlOrganizationIntelligenceConfigTrialConfig>,
            List<Map<String, dynamic>>
          >(
            trialConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ControlOrganizationIntelligenceConfigTrialConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      editionConfig: pulumi.decodeOptionalInput(
        map['editionConfig'],
        pulumi.decodeString,
      ),
      effectiveIntelligenceConfigs: pulumi.decodeOptionalInput(
        map['effectiveIntelligenceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ControlOrganizationIntelligenceConfigEffectiveIntelligenceConfig
              .fromMap,
        ),
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        ControlOrganizationIntelligenceConfigFilter.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      trialConfigs: pulumi.decodeOptionalInput(
        map['trialConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ControlOrganizationIntelligenceConfigTrialConfig.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
