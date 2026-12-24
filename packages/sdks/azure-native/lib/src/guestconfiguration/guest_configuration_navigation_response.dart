// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_parameter_response.dart';
import 'configuration_setting_response.dart';

/// Guest configuration is an artifact that encapsulates DSC configuration and its dependencies. The artifact is a zip file containing DSC configuration (as MOF) and dependent resources and other dependencies like modules.
class const GuestConfigurationNavigationResponse({
  /// Specifies the origin of the configuration.
  required final pulumi.Input<String> assignmentSource,

  /// Specifies the assignment type and execution of the configuration. Possible values are Audit, DeployAndAutoCorrect, ApplyAndAutoCorrect and ApplyAndMonitor.
  final pulumi.Input<String?>? assignmentType,

  /// The configuration parameters for the guest configuration.
  final pulumi.Input<List<ConfigurationParameterResponse>?>?
  configurationParameter,

  /// The protected configuration parameters for the guest configuration.
  final pulumi.Input<List<ConfigurationParameterResponse>?>?
  configurationProtectedParameter,

  /// The configuration setting for the guest configuration.
  required final pulumi.Input<ConfigurationSettingResponse>
  configurationSetting,

  /// Combined hash of the guest configuration package and configuration parameters.
  final pulumi.Input<String?>? contentHash,

  /// Managed identity with storage access of the guest configuration package and configuration parameters.
  final pulumi.Input<String?>? contentManagedIdentity,

  /// Specifies the content type of the configuration. Possible values could be Builtin or Custom.
  required final pulumi.Input<String> contentType,

  /// Uri of the storage where guest configuration package is uploaded.
  final pulumi.Input<String?>? contentUri,

  /// Kind of the guest configuration. For example:DSC
  final pulumi.Input<String?>? kind,

  /// Name of the guest configuration.
  final pulumi.Input<String?>? name,

  /// Version of the guest configuration.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignmentSource': assignmentSource,
      'assignmentType': ?assignmentType,
      'configurationParameter':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationParameterResponse>,
            List<Map<String, dynamic>>
          >(
            configurationParameter,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configurationProtectedParameter':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationParameterResponse>,
            List<Map<String, dynamic>>
          >(
            configurationProtectedParameter,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configurationSetting':
          pulumi.Input.mapInputValue<
            ConfigurationSettingResponse,
            Map<String, dynamic>
          >(configurationSetting, (value) => value.toMap()),
      'contentHash': ?contentHash,
      'contentManagedIdentity': ?contentManagedIdentity,
      'contentType': contentType,
      'contentUri': ?contentUri,
      'kind': ?kind,
      'name': ?name,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignmentSource: pulumi.decodeInput(
        map['assignmentSource'],
        pulumi.decodeString,
      ),
      assignmentType: pulumi.decodeOptionalInput(
        map['assignmentType'],
        pulumi.decodeString,
      ),
      configurationParameter: pulumi.decodeOptionalInput(
        map['configurationParameter'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationParameterResponse.fromMap,
        ),
      ),
      configurationProtectedParameter: pulumi.decodeOptionalInput(
        map['configurationProtectedParameter'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationParameterResponse.fromMap,
        ),
      ),
      configurationSetting: pulumi.decodeObjectInput(
        map['configurationSetting'],
        ConfigurationSettingResponse.fromMap,
      ),
      contentHash: pulumi.decodeOptionalInput(
        map['contentHash'],
        pulumi.decodeString,
      ),
      contentManagedIdentity: pulumi.decodeOptionalInput(
        map['contentManagedIdentity'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
      contentUri: pulumi.decodeOptionalInput(
        map['contentUri'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
