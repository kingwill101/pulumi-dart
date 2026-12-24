// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_healthcare_v1beta1_deidentify_field_metadata_response.dart';
import 'google_cloud_healthcare_v1beta1_deidentify_options_response.dart';

/// Specifies how to handle the de-identification of a FHIR store.
class const FhirFieldConfigResponse({
  /// Specifies FHIR paths to match and how to transform them. Any field that is not matched by a FieldMetadata `action` is passed through to the output dataset unmodified. All extensions will be processed according to keep_extensions. If a field can be matched by more than one FieldMetadata `action`, the first `action` option is applied. Overrides options and the union field `profile` in FhirFieldConfig.
  required final pulumi.Input<
    List<GoogleCloudHealthcareV1beta1DeidentifyFieldMetadataResponse>
  >
  fieldMetadataList,

  /// Specifies additional options, overriding the base ProfileType.
  required final pulumi.Input<
    GoogleCloudHealthcareV1beta1DeidentifyOptionsResponse
  >
  options,

  /// Base profile type for handling FHIR fields.
  required final pulumi.Input<String> profileType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldMetadataList':
          pulumi.Input.mapInputValue<
            List<GoogleCloudHealthcareV1beta1DeidentifyFieldMetadataResponse>,
            List<Map<String, dynamic>>
          >(
            fieldMetadataList,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudHealthcareV1beta1DeidentifyFieldMetadataResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'options':
          pulumi.Input.mapInputValue<
            GoogleCloudHealthcareV1beta1DeidentifyOptionsResponse,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
      'profileType': profileType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldMetadataList: pulumi.decodeInput(
        map['fieldMetadataList'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudHealthcareV1beta1DeidentifyFieldMetadataResponse.fromMap,
        ),
      ),
      options: pulumi.decodeObjectInput(
        map['options'],
        GoogleCloudHealthcareV1beta1DeidentifyOptionsResponse.fromMap,
      ),
      profileType: pulumi.decodeInput(map['profileType'], pulumi.decodeString),
    );
  }
}
