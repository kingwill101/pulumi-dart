// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_configuration_config_file.dart';
import 'get_configuration_protected_file.dart';

/// Result data returned by getConfiguration.
class const GetConfigurationResult({
  /// A `configFile` block as defined below.
  final List<GetConfigurationConfigFile>? configFiles,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? nginxDeploymentId,

  /// The package data for this configuration.
  final String? packageData,

  /// A `protectedFile` block as defined below.
  final List<GetConfigurationProtectedFile>? protectedFiles,

  /// The root file path of this Nginx Configuration.
  final String? rootFile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configFiles': ?switch (configFiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfigurationConfigFile,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'nginxDeploymentId': ?nginxDeploymentId,
      'packageData': ?packageData,
      'protectedFiles': ?switch (protectedFiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfigurationProtectedFile,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'rootFile': ?rootFile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configFiles: pulumi.decodeOptional(
        map['configFiles'],
        (value) =>
            pulumi.decodeObjectList(value, GetConfigurationConfigFile.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      nginxDeploymentId: pulumi.decodeOptional(
        map['nginxDeploymentId'],
        pulumi.decodeString,
      ),
      packageData: pulumi.decodeOptional(
        map['packageData'],
        pulumi.decodeString,
      ),
      protectedFiles: pulumi.decodeOptional(
        map['protectedFiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationProtectedFile.fromMap,
        ),
      ),
      rootFile: pulumi.decodeOptional(map['rootFile'], pulumi.decodeString),
    );
  }
}
