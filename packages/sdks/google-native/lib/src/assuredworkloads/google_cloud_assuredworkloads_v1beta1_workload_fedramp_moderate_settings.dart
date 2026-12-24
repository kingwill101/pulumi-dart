// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_assuredworkloads_v1beta1_workload_kmssettings.dart';

/// Settings specific to resources needed for FedRAMP Moderate.
class const GoogleCloudAssuredworkloadsV1beta1WorkloadFedrampModerateSettings({
  /// Input only. Immutable. Settings used to create a CMEK crypto key.
  final pulumi.Input<GoogleCloudAssuredworkloadsV1beta1WorkloadKMSSettings?>?
  kmsSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAssuredworkloadsV1beta1WorkloadKMSSettings,
            Map<String, dynamic>
          >(kmsSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsSettings: pulumi.decodeOptionalObjectInput(
        map['kmsSettings'],
        GoogleCloudAssuredworkloadsV1beta1WorkloadKMSSettings.fromMap,
      ),
    );
  }
}
