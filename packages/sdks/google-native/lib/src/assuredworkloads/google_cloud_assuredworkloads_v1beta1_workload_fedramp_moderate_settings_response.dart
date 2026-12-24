// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_assuredworkloads_v1beta1_workload_kmssettings_response.dart';

/// Settings specific to resources needed for FedRAMP Moderate.
class const GoogleCloudAssuredworkloadsV1beta1WorkloadFedrampModerateSettingsResponse({
  /// Input only. Immutable. Settings used to create a CMEK crypto key.
  required final pulumi.Input<
    GoogleCloudAssuredworkloadsV1beta1WorkloadKMSSettingsResponse
  >
  kmsSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsSettings':
          pulumi.Input.mapInputValue<
            GoogleCloudAssuredworkloadsV1beta1WorkloadKMSSettingsResponse,
            Map<String, dynamic>
          >(kmsSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsSettings: pulumi.decodeObjectInput(
        map['kmsSettings'],
        GoogleCloudAssuredworkloadsV1beta1WorkloadKMSSettingsResponse.fromMap,
      ),
    );
  }
}
