// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'settings_properties_response_cache.dart';

/// Result data returned by getSetting.
class const GetSettingResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Array of scopes with additional details used by Cost Management in the Azure portal.
  final List<SettingsPropertiesResponseCache>? cache,

  /// Resource Id.
  final String? id,

  /// Resource kind.
  final String? kind,

  /// Resource name.
  final String? name,

  /// Sets the default scope the current user will see when they sign into Azure Cost Management in the Azure portal.
  final String? scope,

  /// Indicates what scope Cost Management in the Azure portal should default to. Allowed values: LastUsed.
  final String? startOn,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'cache': ?switch (cache) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SettingsPropertiesResponseCache,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'scope': ?scope,
      'startOn': ?startOn,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cache: pulumi.decodeOptional(
        map['cache'],
        (value) => pulumi.decodeObjectList(
          value,
          SettingsPropertiesResponseCache.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      startOn: pulumi.decodeOptional(map['startOn'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
