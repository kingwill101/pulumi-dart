// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_theme_configuration.dart';
import 'get_theme_permission.dart';

/// Result data returned by getTheme.
class const GetThemeResult({
  /// ARN of the theme.
  final String? arn,
  final String? awsAccountId,

  /// ID of the theme that a custom theme will inherit from. All themes inherit from one of the starting themes defined by Amazon QuickSight.
  final String? baseThemeId,

  /// Theme configuration, which contains the theme display properties. See configuration.
  final List<GetThemeConfiguration>? configurations,

  /// Time that the theme was created.
  final String? createdTime,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Time that the theme was last updated.
  final String? lastUpdatedTime,

  /// Display name of the theme.
  final String? name,

  /// Set of resource permissions on the theme. See permissions.
  final List<GetThemePermission>? permissions,
  final String? region,

  /// Theme creation status.
  final String? status,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final Map<String, String>? tags,
  final String? themeId,

  /// Description of the current theme version being created/updated.
  final String? versionDescription,

  /// Version number of the theme version.
  final int? versionNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'baseThemeId': ?baseThemeId,
      'configurations': ?switch (configurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetThemeConfiguration, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'createdTime': ?createdTime,
      'id': ?id,
      'lastUpdatedTime': ?lastUpdatedTime,
      'name': ?name,
      'permissions': ?switch (permissions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetThemePermission, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
      'themeId': ?themeId,
      'versionDescription': ?versionDescription,
      'versionNumber': ?versionNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptional(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      baseThemeId: pulumi.decodeOptional(
        map['baseThemeId'],
        pulumi.decodeString,
      ),
      configurations: pulumi.decodeOptional(
        map['configurations'],
        (value) =>
            pulumi.decodeObjectList(value, GetThemeConfiguration.fromMap),
      ),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastUpdatedTime: pulumi.decodeOptional(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptional(
        map['permissions'],
        (value) => pulumi.decodeObjectList(value, GetThemePermission.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      themeId: pulumi.decodeOptional(map['themeId'], pulumi.decodeString),
      versionDescription: pulumi.decodeOptional(
        map['versionDescription'],
        pulumi.decodeString,
      ),
      versionNumber: pulumi.decodeOptional(
        map['versionNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
