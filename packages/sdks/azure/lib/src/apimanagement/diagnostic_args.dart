// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostic_backend_request.dart';
import 'diagnostic_backend_response.dart';
import 'diagnostic_frontend_request.dart';
import 'diagnostic_frontend_response.dart';

/// {@template pulumi_apimanagement_diagnostic_diagnostic_args_doc}
/// The set of arguments for Diagnostic.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_diagnostic_diagnostic_args_doc}
class const DiagnosticArgs({
  /// Always log errors. Send telemetry if there is an erroneous condition, regardless of sampling settings.
  final pulumi.Input<bool?>? alwaysLogErrors,

  /// The id of the target API Management Logger where the API Management Diagnostic should be saved.
  required final pulumi.Input<String> apiManagementLoggerId,

  /// The Name of the API Management Service where this Diagnostic should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementName,

  /// A `backendRequest` block as defined below.
  final pulumi.Input<DiagnosticBackendRequest?>? backendRequest,

  /// A `backendResponse` block as defined below.
  final pulumi.Input<DiagnosticBackendResponse?>? backendResponse,

  /// A `frontendRequest` block as defined below.
  final pulumi.Input<DiagnosticFrontendRequest?>? frontendRequest,

  /// A `frontendResponse` block as defined below.
  final pulumi.Input<DiagnosticFrontendResponse?>? frontendResponse,

  /// The HTTP Correlation Protocol to use. Possible values are `None`, `Legacy` or `W3C`.
  final pulumi.Input<String?>? httpCorrelationProtocol,

  /// The diagnostic identifier for the API Management Service. At this time the supported values are `applicationinsights` and `azuremonitor`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> identifier,

  /// Log client IP address.
  final pulumi.Input<bool?>? logClientIp,

  /// The format of the Operation Name for Application Insights telemetries. Possible values are `Name`, and `Url`.
  final pulumi.Input<String?>? operationNameFormat,

  /// The Name of the Resource Group where the API Management Service exists. Changing this forces a new resource to be created.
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
      'backendRequest':
          ?pulumi.Input.mapOptionalInputValue<
            DiagnosticBackendRequest,
            Map<String, dynamic>
          >(backendRequest, (value) => value.toMap()),
      'backendResponse':
          ?pulumi.Input.mapOptionalInputValue<
            DiagnosticBackendResponse,
            Map<String, dynamic>
          >(backendResponse, (value) => value.toMap()),
      'frontendRequest':
          ?pulumi.Input.mapOptionalInputValue<
            DiagnosticFrontendRequest,
            Map<String, dynamic>
          >(frontendRequest, (value) => value.toMap()),
      'frontendResponse':
          ?pulumi.Input.mapOptionalInputValue<
            DiagnosticFrontendResponse,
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
      backendRequest: pulumi.decodeOptionalObjectInput(
        map['backendRequest'],
        DiagnosticBackendRequest.fromMap,
      ),
      backendResponse: pulumi.decodeOptionalObjectInput(
        map['backendResponse'],
        DiagnosticBackendResponse.fromMap,
      ),
      frontendRequest: pulumi.decodeOptionalObjectInput(
        map['frontendRequest'],
        DiagnosticFrontendRequest.fromMap,
      ),
      frontendResponse: pulumi.decodeOptionalObjectInput(
        map['frontendResponse'],
        DiagnosticFrontendResponse.fromMap,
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
