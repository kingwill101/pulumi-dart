// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_mode_settings.dart';

/// {@template pulumi_monitor_private_link_scope_args_doc}
/// The set of arguments for PrivateLinkScope.
/// {@endtemplate}
/// {@macro pulumi_monitor_private_link_scope_args_doc}
class const PrivateLinkScopeArgs({
  /// Access mode settings
  required final pulumi.Input<AccessModeSettings> accessModeSettings,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Azure Monitor PrivateLinkScope resource.
  final pulumi.Input<String?>? scopeName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessModeSettings':
          pulumi.Input.mapInputValue<AccessModeSettings, Map<String, dynamic>>(
            accessModeSettings,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'scopeName': ?scopeName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessModeSettings: pulumi.decodeObjectInput(
        map['accessModeSettings'],
        AccessModeSettings.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scopeName: pulumi.decodeOptionalInput(
        map['scopeName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
