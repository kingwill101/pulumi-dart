// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_healthcare_v1beta1_dicom_stream_config_response.dart';
import 'notification_config_response_healthcare_v1beta1.dart';

/// Result data returned by getDicomStore.
class const GetDicomStoreHealthcareV1beta1Result({
  /// User-supplied key-value pairs used to organize DICOM stores. Label keys must be between 1 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes, and must conform to the following PCRE regular expression: \p{Ll}\p{Lo}{0,62} Label values are optional, must be between 1 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes, and must conform to the following PCRE regular expression: [\p{Ll}\p{Lo}\p{N}_-]{0,63} No more than 64 labels can be associated with a given store.
  final Map<String, String>? labels,

  /// Resource name of the DICOM store, of the form `projects/{project_id}/locations/{location_id}/datasets/{dataset_id}/dicomStores/{dicom_store_id}`.
  final String? name,

  /// Notification destination for new DICOM instances. Supplied by the client.
  final NotificationConfigResponseHealthcareV1beta1? notificationConfig,

  /// Optional. A list of streaming configs used to configure the destination of streaming exports for every DICOM instance insertion in this DICOM store. After a new config is added to `stream_configs`, DICOM instance insertions are streamed to the new destination. When a config is removed from `stream_configs`, the server stops streaming to that destination. Each config must contain a unique destination.
  final List<GoogleCloudHealthcareV1beta1DicomStreamConfigResponse>?
  streamConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labels': ?labels,
      'name': ?name,
      'notificationConfig': ?notificationConfig?.toMap(),
      'streamConfigs': ?switch (streamConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudHealthcareV1beta1DicomStreamConfigResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notificationConfig: pulumi.decodeNullableObject(
        map['notificationConfig'],
        NotificationConfigResponseHealthcareV1beta1.fromMap,
      ),
      streamConfigs: pulumi.decodeOptional(
        map['streamConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudHealthcareV1beta1DicomStreamConfigResponse.fromMap,
        ),
      ),
    );
  }
}
