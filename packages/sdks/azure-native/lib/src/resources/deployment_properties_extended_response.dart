// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'debug_setting_response.dart';
import 'dependency_response.dart';
import 'error_response_response.dart';
import 'on_error_deployment_extended_response.dart';
import 'parameters_link_response.dart';
import 'provider_response.dart';
import 'resource_reference_response.dart';
import 'template_link_response.dart';

/// Deployment properties with additional details.
class const DeploymentPropertiesExtendedResponse({
  /// The correlation ID of the deployment.
  required final pulumi.Input<String> correlationId,

  /// The debug setting of the deployment.
  required final pulumi.Input<DebugSettingResponse> debugSetting,

  /// The list of deployment dependencies.
  required final pulumi.Input<List<DependencyResponse>> dependencies,

  /// The duration of the template deployment.
  required final pulumi.Input<String> duration,

  /// The deployment error.
  required final pulumi.Input<ErrorResponseResponse> error,

  /// The deployment mode. Possible values are Incremental and Complete.
  required final pulumi.Input<String> mode,

  /// The deployment on error behavior.
  required final pulumi.Input<OnErrorDeploymentExtendedResponse>
  onErrorDeployment,

  /// Array of provisioned resources.
  required final pulumi.Input<List<ResourceReferenceResponse>> outputResources,

  /// Key/value pairs that represent deployment output.
  required final pulumi.Input<dynamic> outputs,

  /// Deployment parameters.
  required final pulumi.Input<dynamic> parameters,

  /// The URI referencing the parameters.
  required final pulumi.Input<ParametersLinkResponse> parametersLink,

  /// The list of resource providers needed for the deployment.
  required final pulumi.Input<List<ProviderResponse>> providers,

  /// Denotes the state of provisioning.
  required final pulumi.Input<String> provisioningState,

  /// The hash produced for the template.
  required final pulumi.Input<String> templateHash,

  /// The URI referencing the template.
  required final pulumi.Input<TemplateLinkResponse> templateLink,

  /// The timestamp of the template deployment.
  required final pulumi.Input<String> timestamp,

  /// Array of validated resources.
  required final pulumi.Input<List<ResourceReferenceResponse>>
  validatedResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'correlationId': correlationId,
      'debugSetting':
          pulumi.Input.mapInputValue<
            DebugSettingResponse,
            Map<String, dynamic>
          >(debugSetting, (value) => value.toMap()),
      'dependencies':
          pulumi.Input.mapInputValue<
            List<DependencyResponse>,
            List<Map<String, dynamic>>
          >(
            dependencies,
            (value) =>
                pulumi.Input.encodeList<
                  DependencyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'duration': duration,
      'error':
          pulumi.Input.mapInputValue<
            ErrorResponseResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'mode': mode,
      'onErrorDeployment':
          pulumi.Input.mapInputValue<
            OnErrorDeploymentExtendedResponse,
            Map<String, dynamic>
          >(onErrorDeployment, (value) => value.toMap()),
      'outputResources':
          pulumi.Input.mapInputValue<
            List<ResourceReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            outputResources,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outputs': outputs,
      'parameters': parameters,
      'parametersLink':
          pulumi.Input.mapInputValue<
            ParametersLinkResponse,
            Map<String, dynamic>
          >(parametersLink, (value) => value.toMap()),
      'providers':
          pulumi.Input.mapInputValue<
            List<ProviderResponse>,
            List<Map<String, dynamic>>
          >(
            providers,
            (value) =>
                pulumi.Input.encodeList<ProviderResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'provisioningState': provisioningState,
      'templateHash': templateHash,
      'templateLink':
          pulumi.Input.mapInputValue<
            TemplateLinkResponse,
            Map<String, dynamic>
          >(templateLink, (value) => value.toMap()),
      'timestamp': timestamp,
      'validatedResources':
          pulumi.Input.mapInputValue<
            List<ResourceReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            validatedResources,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      correlationId: pulumi.decodeInput(
        map['correlationId'],
        pulumi.decodeString,
      ),
      debugSetting: pulumi.decodeObjectInput(
        map['debugSetting'],
        DebugSettingResponse.fromMap,
      ),
      dependencies: pulumi.decodeInput(
        map['dependencies'],
        (value) => pulumi.decodeObjectList(value, DependencyResponse.fromMap),
      ),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      error: pulumi.decodeObjectInput(
        map['error'],
        ErrorResponseResponse.fromMap,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      onErrorDeployment: pulumi.decodeObjectInput(
        map['onErrorDeployment'],
        OnErrorDeploymentExtendedResponse.fromMap,
      ),
      outputResources: pulumi.decodeInput(
        map['outputResources'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceReferenceResponse.fromMap),
      ),
      outputs: pulumi.decodeInput(map['outputs'], (value) => value),
      parameters: pulumi.decodeInput(map['parameters'], (value) => value),
      parametersLink: pulumi.decodeObjectInput(
        map['parametersLink'],
        ParametersLinkResponse.fromMap,
      ),
      providers: pulumi.decodeInput(
        map['providers'],
        (value) => pulumi.decodeObjectList(value, ProviderResponse.fromMap),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      templateHash: pulumi.decodeInput(
        map['templateHash'],
        pulumi.decodeString,
      ),
      templateLink: pulumi.decodeObjectInput(
        map['templateLink'],
        TemplateLinkResponse.fromMap,
      ),
      timestamp: pulumi.decodeInput(map['timestamp'], pulumi.decodeString),
      validatedResources: pulumi.decodeInput(
        map['validatedResources'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceReferenceResponse.fromMap),
      ),
    );
  }
}
