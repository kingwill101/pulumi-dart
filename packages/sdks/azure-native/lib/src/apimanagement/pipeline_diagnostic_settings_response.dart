// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_message_diagnostic_response.dart';

/// Diagnostic settings for incoming/outgoing HTTP messages to the Gateway.
class const PipelineDiagnosticSettingsResponse({
  /// Diagnostic settings for request.
  final pulumi.Input<HttpMessageDiagnosticResponse?>? request,

  /// Diagnostic settings for response.
  final pulumi.Input<HttpMessageDiagnosticResponse?>? response,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'request':
          ?pulumi.Input.mapOptionalInputValue<
            HttpMessageDiagnosticResponse,
            Map<String, dynamic>
          >(request, (value) => value.toMap()),
      'response':
          ?pulumi.Input.mapOptionalInputValue<
            HttpMessageDiagnosticResponse,
            Map<String, dynamic>
          >(response, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      request: pulumi.decodeOptionalObjectInput(
        map['request'],
        HttpMessageDiagnosticResponse.fromMap,
      ),
      response: pulumi.decodeOptionalObjectInput(
        map['response'],
        HttpMessageDiagnosticResponse.fromMap,
      ),
    );
  }
}
