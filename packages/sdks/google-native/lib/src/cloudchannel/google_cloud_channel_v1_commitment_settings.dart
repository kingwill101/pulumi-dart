// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_renewal_settings.dart';

/// Commitment settings for commitment-based offers.
class const GoogleCloudChannelV1CommitmentSettings({
  /// Optional. Renewal settings applicable for a commitment-based Offer.
  final pulumi.Input<GoogleCloudChannelV1RenewalSettings?>? renewalSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'renewalSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudChannelV1RenewalSettings,
            Map<String, dynamic>
          >(renewalSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      renewalSettings: pulumi.decodeOptionalObjectInput(
        map['renewalSettings'],
        GoogleCloudChannelV1RenewalSettings.fromMap,
      ),
    );
  }
}
