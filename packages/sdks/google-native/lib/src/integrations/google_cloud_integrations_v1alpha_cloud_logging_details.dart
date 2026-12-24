// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_cloud_logging_details_cloud_logging_severity.dart';

/// Cloud Logging details for execution info
class const GoogleCloudIntegrationsV1alphaCloudLoggingDetails({
  /// Optional. Severity selected by the customer for the logs to be sent to Cloud Logging, for the integration version getting executed.
  final pulumi.Input<
    GoogleCloudIntegrationsV1alphaCloudLoggingDetailsCloudLoggingSeverity?
  >?
  cloudLoggingSeverity,

  /// Optional. Status of whether Cloud Logging is enabled or not for the integration version getting executed.
  final pulumi.Input<bool?>? enableCloudLogging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudLoggingSeverity':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaCloudLoggingDetailsCloudLoggingSeverity,
            String
          >(cloudLoggingSeverity, (value) => value.wireValue),
      'enableCloudLogging': ?enableCloudLogging,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudLoggingSeverity: pulumi.decodeEnumOptionalInput(
        map['cloudLoggingSeverity'],
        GoogleCloudIntegrationsV1alphaCloudLoggingDetailsCloudLoggingSeverity
            .fromValue,
      ),
      enableCloudLogging: pulumi.decodeOptionalInput(
        map['enableCloudLogging'],
        pulumi.decodeBool,
      ),
    );
  }
}
