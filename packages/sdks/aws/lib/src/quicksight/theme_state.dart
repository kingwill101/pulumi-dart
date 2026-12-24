// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'theme_configuration.dart';
import 'theme_permission.dart';

/// Input properties used for looking up and filtering Theme resources.
class const ThemeState({
  /// ARN of the theme.
  final pulumi.Input<String?>? arn,

  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// ID of the theme that a custom theme will inherit from. All themes inherit from one of the starting themes defined by Amazon QuickSight. For a list of the starting themes, use ListThemes or choose Themes from within an analysis.
  final pulumi.Input<String?>? baseThemeId,

  /// Theme configuration, which contains the theme display properties. See configuration.
  final pulumi.Input<ThemeConfiguration?>? configuration,

  /// Time that the theme was created.
  final pulumi.Input<String?>? createdTime,

  /// Time that the theme was last updated.
  final pulumi.Input<String?>? lastUpdatedTime,

  /// Display name of the theme.
  final pulumi.Input<String?>? name,

  /// Set of resource permissions on the theme. Maximum of 64 items. See permissions.
  final pulumi.Input<List<ThemePermission>?>? permissions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Theme creation status.
  final pulumi.Input<String?>? status,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Identifier of the theme.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? themeId,

  /// Description of the current theme version being created/updated.
  final pulumi.Input<String?>? versionDescription,

  /// Version number of the theme version.
  final pulumi.Input<int?>? versionNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'baseThemeId': ?baseThemeId,
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            ThemeConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'createdTime': ?createdTime,
      'lastUpdatedTime': ?lastUpdatedTime,
      'name': ?name,
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThemePermission>,
            List<Map<String, dynamic>>
          >(
            permissions,
            (value) =>
                pulumi.Input.encodeList<ThemePermission, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'themeId': ?themeId,
      'versionDescription': ?versionDescription,
      'versionNumber': ?versionNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      baseThemeId: pulumi.decodeOptionalInput(
        map['baseThemeId'],
        pulumi.decodeString,
      ),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        ThemeConfiguration.fromMap,
      ),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      lastUpdatedTime: pulumi.decodeOptionalInput(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeObjectList(value, ThemePermission.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      themeId: pulumi.decodeOptionalInput(map['themeId'], pulumi.decodeString),
      versionDescription: pulumi.decodeOptionalInput(
        map['versionDescription'],
        pulumi.decodeString,
      ),
      versionNumber: pulumi.decodeOptionalInput(
        map['versionNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
