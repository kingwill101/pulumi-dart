// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_profile_properties.dart';

/// {@template pulumi_automanage_configuration_profiles_version_args_doc}
/// The set of arguments for ConfigurationProfilesVersion.
/// {@endtemplate}
/// {@macro pulumi_automanage_configuration_profiles_version_args_doc}
class const ConfigurationProfilesVersionArgs({
  /// Name of the configuration profile.
  required final pulumi.Input<String> configurationProfileName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Properties of the configuration profile.
  final pulumi.Input<ConfigurationProfileProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The configuration profile version name.
  final pulumi.Input<String?>? versionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationProfileName': configurationProfileName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationProfileProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'versionName': ?versionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationProfileName: pulumi.decodeInput(
        map['configurationProfileName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ConfigurationProfileProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      versionName: pulumi.decodeOptionalInput(
        map['versionName'],
        pulumi.decodeString,
      ),
    );
  }
}
