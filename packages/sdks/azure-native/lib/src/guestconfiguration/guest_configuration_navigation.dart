// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_parameter.dart';

/// Guest configuration is an artifact that encapsulates DSC configuration and its dependencies. The artifact is a zip file containing DSC configuration (as MOF) and dependent resources and other dependencies like modules.
class const GuestConfigurationNavigation({
  /// Specifies the assignment type and execution of the configuration. Possible values are Audit, DeployAndAutoCorrect, ApplyAndAutoCorrect and ApplyAndMonitor.
  final pulumi.Input<dynamic>? assignmentType,

  /// The configuration parameters for the guest configuration.
  final pulumi.Input<List<ConfigurationParameter>?>? configurationParameter,

  /// The protected configuration parameters for the guest configuration.
  final pulumi.Input<List<ConfigurationParameter>?>?
  configurationProtectedParameter,

  /// Combined hash of the guest configuration package and configuration parameters.
  final pulumi.Input<String?>? contentHash,

  /// Managed identity with storage access of the guest configuration package and configuration parameters.
  final pulumi.Input<String?>? contentManagedIdentity,

  /// Uri of the storage where guest configuration package is uploaded.
  final pulumi.Input<String?>? contentUri,

  /// Kind of the guest configuration. For example:DSC
  final pulumi.Input<dynamic>? kind,

  /// Name of the guest configuration.
  final pulumi.Input<String?>? name,

  /// Version of the guest configuration.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignmentType': ?assignmentType,
      'configurationParameter':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationParameter>,
            List<Map<String, dynamic>>
          >(
            configurationParameter,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configurationProtectedParameter':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationParameter>,
            List<Map<String, dynamic>>
          >(
            configurationProtectedParameter,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'contentHash': ?contentHash,
      'contentManagedIdentity': ?contentManagedIdentity,
      'contentUri': ?contentUri,
      'kind': ?kind,
      'name': ?name,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignmentType: pulumi.decodeOptionalInput(
        map['assignmentType'],
        (value) => value,
      ),
      configurationParameter: pulumi.decodeOptionalInput(
        map['configurationParameter'],
        (value) =>
            pulumi.decodeObjectList(value, ConfigurationParameter.fromMap),
      ),
      configurationProtectedParameter: pulumi.decodeOptionalInput(
        map['configurationProtectedParameter'],
        (value) =>
            pulumi.decodeObjectList(value, ConfigurationParameter.fromMap),
      ),
      contentHash: pulumi.decodeOptionalInput(
        map['contentHash'],
        pulumi.decodeString,
      ),
      contentManagedIdentity: pulumi.decodeOptionalInput(
        map['contentManagedIdentity'],
        pulumi.decodeString,
      ),
      contentUri: pulumi.decodeOptionalInput(
        map['contentUri'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
