// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_message_diagnostic.dart';

/// Diagnostic settings for incoming/outgoing HTTP messages to the Gateway.
class const PipelineDiagnosticSettings({
  /// Diagnostic settings for request.
  final pulumi.Input<HttpMessageDiagnostic?>? request,

  /// Diagnostic settings for response.
  final pulumi.Input<HttpMessageDiagnostic?>? response,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'request':
          ?pulumi.Input.mapOptionalInputValue<
            HttpMessageDiagnostic,
            Map<String, dynamic>
          >(request, (value) => value.toMap()),
      'response':
          ?pulumi.Input.mapOptionalInputValue<
            HttpMessageDiagnostic,
            Map<String, dynamic>
          >(response, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      request: pulumi.decodeOptionalObjectInput(
        map['request'],
        HttpMessageDiagnostic.fromMap,
      ),
      response: pulumi.decodeOptionalObjectInput(
        map['response'],
        HttpMessageDiagnostic.fromMap,
      ),
    );
  }
}
