// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dicom_config_response.dart';
import 'fhir_config_response.dart';
import 'image_config_response.dart';
import 'text_config_response.dart';

/// Configures de-id options specific to different types of content. Each submessage customizes the handling of an https://tools.ietf.org/html/rfc6838 media type or subtype. Configs are applied in a nested manner at runtime.
class const DeidentifyConfigResponse({
  /// Configures de-id of application/DICOM content.
  required final pulumi.Input<DicomConfigResponse> dicom,

  /// Configures de-id of application/FHIR content.
  required final pulumi.Input<FhirConfigResponse> fhir,

  /// Configures de-identification of image pixels wherever they are found in the source_dataset.
  required final pulumi.Input<ImageConfigResponse> image,

  /// Configures de-identification of text wherever it is found in the source_dataset.
  required final pulumi.Input<TextConfigResponse> text,

  /// Ensures in-flight data remains in the region of origin during de-identification. Using this option results in a significant reduction of throughput, and is not compatible with `LOCATION` or `ORGANIZATION_NAME` infoTypes. `LOCATION` must be excluded within TextConfig, and must also be excluded within ImageConfig if image redaction is required.
  required final pulumi.Input<bool> useRegionalDataProcessing,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dicom':
          pulumi.Input.mapInputValue<DicomConfigResponse, Map<String, dynamic>>(
            dicom,
            (value) => value.toMap(),
          ),
      'fhir':
          pulumi.Input.mapInputValue<FhirConfigResponse, Map<String, dynamic>>(
            fhir,
            (value) => value.toMap(),
          ),
      'image':
          pulumi.Input.mapInputValue<ImageConfigResponse, Map<String, dynamic>>(
            image,
            (value) => value.toMap(),
          ),
      'text':
          pulumi.Input.mapInputValue<TextConfigResponse, Map<String, dynamic>>(
            text,
            (value) => value.toMap(),
          ),
      'useRegionalDataProcessing': useRegionalDataProcessing,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dicom: pulumi.decodeObjectInput(
        map['dicom'],
        DicomConfigResponse.fromMap,
      ),
      fhir: pulumi.decodeObjectInput(map['fhir'], FhirConfigResponse.fromMap),
      image: pulumi.decodeObjectInput(
        map['image'],
        ImageConfigResponse.fromMap,
      ),
      text: pulumi.decodeObjectInput(map['text'], TextConfigResponse.fromMap),
      useRegionalDataProcessing: pulumi.decodeInput(
        map['useRegionalDataProcessing'],
        pulumi.decodeBool,
      ),
    );
  }
}
