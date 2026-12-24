// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'theme_configuration.dart';
import 'theme_permission.dart';

/// {@template pulumi_quicksight_theme_theme_args_doc}
/// The set of arguments for Theme.
/// {@endtemplate}
/// {@macro pulumi_quicksight_theme_theme_args_doc}
class const ThemeArgs({
  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// ID of the theme that a custom theme will inherit from. All themes inherit from one of the starting themes defined by Amazon QuickSight. For a list of the starting themes, use ListThemes or choose Themes from within an analysis.
  required final pulumi.Input<String> baseThemeId,

  /// Theme configuration, which contains the theme display properties. See configuration.
  final pulumi.Input<ThemeConfiguration?>? configuration,

  /// Display name of the theme.
  final pulumi.Input<String?>? name,

  /// Set of resource permissions on the theme. Maximum of 64 items. See permissions.
  final pulumi.Input<List<ThemePermission>?>? permissions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Identifier of the theme.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> themeId,

  /// Description of the current theme version being created/updated.
  final pulumi.Input<String?>? versionDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'baseThemeId': baseThemeId,
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            ThemeConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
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
      'tags': ?tags,
      'themeId': themeId,
      'versionDescription': ?versionDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      baseThemeId: pulumi.decodeInput(map['baseThemeId'], pulumi.decodeString),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        ThemeConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeObjectList(value, ThemePermission.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      themeId: pulumi.decodeInput(map['themeId'], pulumi.decodeString),
      versionDescription: pulumi.decodeOptionalInput(
        map['versionDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
