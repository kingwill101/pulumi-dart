// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_renewal_settings_response.dart';

/// Commitment settings for commitment-based offers.
class const GoogleCloudChannelV1CommitmentSettingsResponse({
  /// Commitment end timestamp.
  required final pulumi.Input<String> endTime,

  /// Optional. Renewal settings applicable for a commitment-based Offer.
  required final pulumi.Input<GoogleCloudChannelV1RenewalSettingsResponse>
  renewalSettings,

  /// Commitment start timestamp.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': endTime,
      'renewalSettings':
          pulumi.Input.mapInputValue<
            GoogleCloudChannelV1RenewalSettingsResponse,
            Map<String, dynamic>
          >(renewalSettings, (value) => value.toMap()),
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      renewalSettings: pulumi.decodeObjectInput(
        map['renewalSettings'],
        GoogleCloudChannelV1RenewalSettingsResponse.fromMap,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
