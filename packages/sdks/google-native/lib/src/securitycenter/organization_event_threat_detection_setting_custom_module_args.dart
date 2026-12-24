// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_event_threat_detection_setting_custom_module_enablement_state.dart';

/// {@template pulumi_securitycenter_v1_organization_event_threat_detection_setting_custom_module_args_doc}
/// The set of arguments for OrganizationEventThreatDetectionSettingCustomModule.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_v1_organization_event_threat_detection_setting_custom_module_args_doc}
class const OrganizationEventThreatDetectionSettingCustomModuleArgs({
  /// Config for the module. For the resident module, its config value is defined at this level. For the inherited module, its config value is inherited from the ancestor module.
  final pulumi.Input<Map<String, String>?>? config,

  /// The description for the module.
  final pulumi.Input<String?>? description,

  /// The human readable name to be displayed for the module.
  final pulumi.Input<String?>? displayName,

  /// The state of enablement for the module at the given level of the hierarchy.
  final pulumi.Input<
    OrganizationEventThreatDetectionSettingCustomModuleEnablementState?
  >?
  enablementState,

  /// Immutable. The resource name of the Event Threat Detection custom module. Its format is: * "organizations/{organization}/eventThreatDetectionSettings/customModules/{module}". * "folders/{folder}/eventThreatDetectionSettings/customModules/{module}". * "projects/{project}/eventThreatDetectionSettings/customModules/{module}".
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// Type for the module. e.g. CONFIGURABLE_BAD_IP.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config': ?config,
      'description': ?description,
      'displayName': ?displayName,
      'enablementState':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationEventThreatDetectionSettingCustomModuleEnablementState,
            String
          >(enablementState, (value) => value.wireValue),
      'name': ?name,
      'organizationId': organizationId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalInput(
        map['config'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enablementState: pulumi.decodeEnumOptionalInput(
        map['enablementState'],
        OrganizationEventThreatDetectionSettingCustomModuleEnablementState
            .fromValue,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
