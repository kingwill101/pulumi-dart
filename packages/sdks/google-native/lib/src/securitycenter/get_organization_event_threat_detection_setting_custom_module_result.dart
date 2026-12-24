// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOrganizationEventThreatDetectionSettingCustomModule.
class const GetOrganizationEventThreatDetectionSettingCustomModuleResult({
  /// Config for the module. For the resident module, its config value is defined at this level. For the inherited module, its config value is inherited from the ancestor module.
  final Map<String, String>? config,

  /// The description for the module.
  final String? description,

  /// The human readable name to be displayed for the module.
  final String? displayName,

  /// The state of enablement for the module at the given level of the hierarchy.
  final String? enablementState,

  /// The editor the module was last updated by.
  final String? lastEditor,

  /// Immutable. The resource name of the Event Threat Detection custom module. Its format is: * "organizations/{organization}/eventThreatDetectionSettings/customModules/{module}". * "folders/{folder}/eventThreatDetectionSettings/customModules/{module}". * "projects/{project}/eventThreatDetectionSettings/customModules/{module}".
  final String? name,

  /// Type for the module. e.g. CONFIGURABLE_BAD_IP.
  final String? type,

  /// The time the module was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config': ?config,
      'description': ?description,
      'displayName': ?displayName,
      'enablementState': ?enablementState,
      'lastEditor': ?lastEditor,
      'name': ?name,
      'type': ?type,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptional(
        map['config'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      enablementState: pulumi.decodeOptional(
        map['enablementState'],
        pulumi.decodeString,
      ),
      lastEditor: pulumi.decodeOptional(map['lastEditor'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
