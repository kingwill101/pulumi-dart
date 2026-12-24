// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_scope.dart';
import 'automation_source.dart';

/// {@template pulumi_security_automation_args_doc}
/// The set of arguments for Automation.
/// {@endtemplate}
/// {@macro pulumi_security_automation_args_doc}
class const AutomationArgs({
  /// A collection of the actions which are triggered if all the configured rules evaluations, within at least one rule set, are true.
  final pulumi.Input<List<dynamic>?>? actions,

  /// The security automation name.
  final pulumi.Input<String?>? automationName,

  /// The security automation description.
  final pulumi.Input<String?>? description,

  /// Indicates whether the security automation is enabled.
  final pulumi.Input<bool?>? isEnabled,

  /// Kind of the resource
  final pulumi.Input<String?>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// A collection of scopes on which the security automations logic is applied. Supported scopes are the subscription itself or a resource group under that subscription. The automation will only apply on defined scopes.
  final pulumi.Input<List<AutomationScope>?>? scopes,

  /// A collection of the source event types which evaluate the security automation set of rules.
  final pulumi.Input<List<AutomationSource>?>? sources,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'automationName': ?automationName,
      'description': ?description,
      'isEnabled': ?isEnabled,
      'kind': ?kind,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'scopes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationScope>,
            List<Map<String, dynamic>>
          >(
            scopes,
            (value) =>
                pulumi.Input.encodeList<AutomationScope, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutomationSource>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<AutomationSource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      automationName: pulumi.decodeOptionalInput(
        map['automationName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeObjectList(value, AutomationScope.fromMap),
      ),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(value, AutomationSource.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
