// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cloud Logging details for execution info
class const GoogleCloudIntegrationsV1alphaCloudLoggingDetailsResponse({
  /// Optional. Severity selected by the customer for the logs to be sent to Cloud Logging, for the integration version getting executed.
  required final pulumi.Input<String> cloudLoggingSeverity,

  /// Optional. Status of whether Cloud Logging is enabled or not for the integration version getting executed.
  required final pulumi.Input<bool> enableCloudLogging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudLoggingSeverity': cloudLoggingSeverity,
      'enableCloudLogging': enableCloudLogging,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudLoggingSeverity: pulumi.decodeInput(
        map['cloudLoggingSeverity'],
        pulumi.decodeString,
      ),
      enableCloudLogging: pulumi.decodeInput(
        map['enableCloudLogging'],
        pulumi.decodeBool,
      ),
    );
  }
}
