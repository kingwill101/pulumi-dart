// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dicom_store_notification_config.dart';
import 'dicom_store_stream_config.dart';

/// {@template pulumi_healthcare_dicom_store_dicom_store_args_doc}
/// The set of arguments for DicomStore.
/// {@endtemplate}
/// {@macro pulumi_healthcare_dicom_store_dicom_store_args_doc}
class const DicomStoreArgs({
  /// Identifies the dataset addressed by this request. Must be in the format
  /// 'projects/{project}/locations/{location}/datasets/{dataset}'
  required final pulumi.Input<String> dataset,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User-supplied key-value pairs used to organize DICOM stores.
  /// Label keys must be between 1 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes, and must
  /// conform to the following PCRE regular expression: [\p{Ll}\p{Lo}][\p{Ll}\p{Lo}\p{N}_-]{0,62}
  /// Label values are optional, must be between 1 and 63 characters long, have a UTF-8 encoding of maximum 128
  /// bytes, and must conform to the following PCRE regular expression: [\p{Ll}\p{Lo}\p{N}_-]{0,63}
  /// No more than 64 labels can be associated with a given store.
  /// An object containing a list of "key": value pairs.
  /// Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The resource name for the DicomStore.
  /// ** Changing this property may recreate the Dicom store (removing all data) **
  final pulumi.Input<String?>? name,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<DicomStoreNotificationConfig?>? notificationConfig,

  /// (Optional, Beta)
  /// To enable streaming to BigQuery, configure the streamConfigs object in your DICOM store.
  /// streamConfigs is an array, so you can specify multiple BigQuery destinations. You can stream metadata from a single DICOM store to up to five BigQuery tables in a BigQuery dataset.
  /// Structure is documented below.
  final pulumi.Input<List<DicomStoreStreamConfig>?>? streamConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset': dataset,
      'deletionPolicy': ?deletionPolicy,
      'labels': ?labels,
      'name': ?name,
      'notificationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DicomStoreNotificationConfig,
            Map<String, dynamic>
          >(notificationConfig, (value) => value.toMap()),
      'streamConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DicomStoreStreamConfig>,
            List<Map<String, dynamic>>
          >(
            streamConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  DicomStoreStreamConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeInput(map['dataset'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notificationConfig: pulumi.decodeOptionalObjectInput(
        map['notificationConfig'],
        DicomStoreNotificationConfig.fromMap,
      ),
      streamConfigs: pulumi.decodeOptionalInput(
        map['streamConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, DicomStoreStreamConfig.fromMap),
      ),
    );
  }
}
