// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_diagnostic_backend_request.dart';
import 'api_diagnostic_backend_response.dart';
import 'api_diagnostic_frontend_request.dart';
import 'api_diagnostic_frontend_response.dart';

/// {@template pulumi_apimanagement_api_diagnostic_api_diagnostic_args_doc}
/// The set of arguments for ApiDiagnostic.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_api_diagnostic_api_diagnostic_args_doc}
class const ApiDiagnosticArgs({
  /// Always log errors. Send telemetry if there is an erroneous condition, regardless of sampling settings.
  final pulumi.Input<bool?>? alwaysLogErrors,

  /// The ID (name) of the Diagnostics Logger.
  required final pulumi.Input<String> apiManagementLoggerId,

  /// The name of the API Management Service instance. Changing this forces a new API Management Service API Diagnostics Logs to be created.
  required final pulumi.Input<String> apiManagementName,

  /// The name of the API on which to configure the Diagnostics Logs. Changing this forces a new API Management Service API Diagnostics Logs to be created.
  required final pulumi.Input<String> apiName,

  /// A `backendRequest` block as defined below.
  final pulumi.Input<ApiDiagnosticBackendRequest?>? backendRequest,

  /// A `backendResponse` block as defined below.
  final pulumi.Input<ApiDiagnosticBackendResponse?>? backendResponse,

  /// A `frontendRequest` block as defined below.
  final pulumi.Input<ApiDiagnosticFrontendRequest?>? frontendRequest,

  /// A `frontendResponse` block as defined below.
  final pulumi.Input<ApiDiagnosticFrontendResponse?>? frontendResponse,

  /// The HTTP Correlation Protocol to use. Possible values are `None`, `Legacy` or `W3C`.
  final pulumi.Input<String?>? httpCorrelationProtocol,

  /// Identifier of the Diagnostics Logs. Possible values are `applicationinsights` and `azuremonitor`. Changing this forces a new API Management Service API Diagnostics Logs to be created.
  required final pulumi.Input<String> identifier,

  /// Log client IP address.
  final pulumi.Input<bool?>? logClientIp,

  /// The format of the Operation Name for Application Insights telemetries. Possible values are `Name`, and `Url`. Defaults to `Name`.
  final pulumi.Input<String?>? operationNameFormat,

  /// The name of the Resource Group where the API Management Service API Diagnostics Logs should exist. Changing this forces a new API Management Service API Diagnostics Logs to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Sampling (%). For high traffic APIs, please read this [documentation](https://docs.microsoft.com/azure/api-management/api-management-howto-app-insights#performance-implications-and-log-sampling) to understand performance implications and log sampling. Valid values are between `0.0` and `100.0`.
  final pulumi.Input<double?>? samplingPercentage,

  /// Logging verbosity. Possible values are `verbose`, `information` or `error`.
  final pulumi.Input<String?>? verbosity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysLogErrors': ?alwaysLogErrors,
      'apiManagementLoggerId': apiManagementLoggerId,
      'apiManagementName': apiManagementName,
      'apiName': apiName,
      'backendRequest':
          ?pulumi.Input.mapOptionalInputValue<
            ApiDiagnosticBackendRequest,
            Map<String, dynamic>
          >(backendRequest, (value) => value.toMap()),
      'backendResponse':
          ?pulumi.Input.mapOptionalInputValue<
            ApiDiagnosticBackendResponse,
            Map<String, dynamic>
          >(backendResponse, (value) => value.toMap()),
      'frontendRequest':
          ?pulumi.Input.mapOptionalInputValue<
            ApiDiagnosticFrontendRequest,
            Map<String, dynamic>
          >(frontendRequest, (value) => value.toMap()),
      'frontendResponse':
          ?pulumi.Input.mapOptionalInputValue<
            ApiDiagnosticFrontendResponse,
            Map<String, dynamic>
          >(frontendResponse, (value) => value.toMap()),
      'httpCorrelationProtocol': ?httpCorrelationProtocol,
      'identifier': identifier,
      'logClientIp': ?logClientIp,
      'operationNameFormat': ?operationNameFormat,
      'resourceGroupName': resourceGroupName,
      'samplingPercentage': ?samplingPercentage,
      'verbosity': ?verbosity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alwaysLogErrors: pulumi.decodeOptionalInput(
        map['alwaysLogErrors'],
        pulumi.decodeBool,
      ),
      apiManagementLoggerId: pulumi.decodeInput(
        map['apiManagementLoggerId'],
        pulumi.decodeString,
      ),
      apiManagementName: pulumi.decodeInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      apiName: pulumi.decodeInput(map['apiName'], pulumi.decodeString),
      backendRequest: pulumi.decodeOptionalObjectInput(
        map['backendRequest'],
        ApiDiagnosticBackendRequest.fromMap,
      ),
      backendResponse: pulumi.decodeOptionalObjectInput(
        map['backendResponse'],
        ApiDiagnosticBackendResponse.fromMap,
      ),
      frontendRequest: pulumi.decodeOptionalObjectInput(
        map['frontendRequest'],
        ApiDiagnosticFrontendRequest.fromMap,
      ),
      frontendResponse: pulumi.decodeOptionalObjectInput(
        map['frontendResponse'],
        ApiDiagnosticFrontendResponse.fromMap,
      ),
      httpCorrelationProtocol: pulumi.decodeOptionalInput(
        map['httpCorrelationProtocol'],
        pulumi.decodeString,
      ),
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
      logClientIp: pulumi.decodeOptionalInput(
        map['logClientIp'],
        pulumi.decodeBool,
      ),
      operationNameFormat: pulumi.decodeOptionalInput(
        map['operationNameFormat'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      samplingPercentage: pulumi.decodeOptionalInput(
        map['samplingPercentage'],
        pulumi.decodeNumber,
      ),
      verbosity: pulumi.decodeOptionalInput(
        map['verbosity'],
        pulumi.decodeString,
      ),
    );
  }
}
