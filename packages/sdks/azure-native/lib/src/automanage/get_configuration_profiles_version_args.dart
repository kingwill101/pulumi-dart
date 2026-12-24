// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automanage_get_configuration_profiles_version_args_doc}
/// Arguments for getConfigurationProfilesVersion.
/// {@endtemplate}
/// {@macro pulumi_automanage_get_configuration_profiles_version_args_doc}
class const GetConfigurationProfilesVersionArgs({
  /// The configuration profile name.
  required final pulumi.Input<String> configurationProfileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The configuration profile version name.
  required final pulumi.Input<String> versionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationProfileName': configurationProfileName,
      'resourceGroupName': resourceGroupName,
      'versionName': versionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationProfileName: pulumi.decodeInput(
        map['configurationProfileName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      versionName: pulumi.decodeInput(map['versionName'], pulumi.decodeString),
    );
  }
}
