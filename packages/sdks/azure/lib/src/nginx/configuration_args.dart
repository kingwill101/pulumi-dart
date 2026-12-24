// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_config_file.dart';
import 'configuration_protected_file.dart';

/// {@template pulumi_nginx_configuration_configuration_args_doc}
/// The set of arguments for Configuration.
/// {@endtemplate}
/// {@macro pulumi_nginx_configuration_configuration_args_doc}
class const ConfigurationArgs({
  /// One or more `configFile` blocks as defined below.
  final pulumi.Input<List<ConfigurationConfigFile>?>? configFiles,

  /// The ID of the Nginx Deployment. Changing this forces a new Nginx Configuration to be created.
  required final pulumi.Input<String> nginxDeploymentId,

  /// Specifies the package data for this configuration.
  final pulumi.Input<String?>? packageData,

  /// One or more `protectedFile` blocks with sensitive information as defined below. If specified `configFile` must also be specified.
  final pulumi.Input<List<ConfigurationProtectedFile>?>? protectedFiles,

  /// Specifies the root file path of this Nginx Configuration.
  required final pulumi.Input<String> rootFile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configFiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationConfigFile>,
            List<Map<String, dynamic>>
          >(
            configFiles,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationConfigFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nginxDeploymentId': nginxDeploymentId,
      'packageData': ?packageData,
      'protectedFiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationProtectedFile>,
            List<Map<String, dynamic>>
          >(
            protectedFiles,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationProtectedFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rootFile': rootFile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configFiles: pulumi.decodeOptionalInput(
        map['configFiles'],
        (value) =>
            pulumi.decodeObjectList(value, ConfigurationConfigFile.fromMap),
      ),
      nginxDeploymentId: pulumi.decodeInput(
        map['nginxDeploymentId'],
        pulumi.decodeString,
      ),
      packageData: pulumi.decodeOptionalInput(
        map['packageData'],
        pulumi.decodeString,
      ),
      protectedFiles: pulumi.decodeOptionalInput(
        map['protectedFiles'],
        (value) =>
            pulumi.decodeObjectList(value, ConfigurationProtectedFile.fromMap),
      ),
      rootFile: pulumi.decodeInput(map['rootFile'], pulumi.decodeString),
    );
  }
}
