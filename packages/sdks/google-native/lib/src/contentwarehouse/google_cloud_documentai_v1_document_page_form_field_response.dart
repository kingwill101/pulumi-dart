// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_page_detected_language_response.dart';
import 'google_cloud_documentai_v1_document_page_layout_response.dart';
import 'google_cloud_documentai_v1_document_provenance_response.dart';

/// A form field detected on the page.
class const GoogleCloudDocumentaiV1DocumentPageFormFieldResponse({
  /// Created for Labeling UI to export key text. If corrections were made to the text identified by the `field_name.text_anchor`, this field will contain the correction.
  required final pulumi.Input<String> correctedKeyText,

  /// Created for Labeling UI to export value text. If corrections were made to the text identified by the `field_value.text_anchor`, this field will contain the correction.
  required final pulumi.Input<String> correctedValueText,

  /// Layout for the FormField name. e.g. `Address`, `Email`, `Grand total`, `Phone number`, etc.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageLayoutResponse>
  fieldName,

  /// Layout for the FormField value.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageLayoutResponse>
  fieldValue,

  /// A list of detected languages for name together with confidence.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageDetectedLanguageResponse>
  >
  nameDetectedLanguages,

  /// The history of this annotation.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentProvenanceResponse>
  provenance,

  /// A list of detected languages for value together with confidence.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageDetectedLanguageResponse>
  >
  valueDetectedLanguages,

  /// If the value is non-textual, this field represents the type. Current valid values are: - blank (this indicates the `field_value` is normal text) - `unfilled_checkbox` - `filled_checkbox`
  required final pulumi.Input<String> valueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'correctedKeyText': correctedKeyText,
      'correctedValueText': correctedValueText,
      'fieldName':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentPageLayoutResponse,
            Map<String, dynamic>
          >(fieldName, (value) => value.toMap()),
      'fieldValue':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentPageLayoutResponse,
            Map<String, dynamic>
          >(fieldValue, (value) => value.toMap()),
      'nameDetectedLanguages':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageDetectedLanguageResponse>,
            List<Map<String, dynamic>>
          >(
            nameDetectedLanguages,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageDetectedLanguageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provenance':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentProvenanceResponse,
            Map<String, dynamic>
          >(provenance, (value) => value.toMap()),
      'valueDetectedLanguages':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageDetectedLanguageResponse>,
            List<Map<String, dynamic>>
          >(
            valueDetectedLanguages,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageDetectedLanguageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'valueType': valueType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      correctedKeyText: pulumi.decodeInput(
        map['correctedKeyText'],
        pulumi.decodeString,
      ),
      correctedValueText: pulumi.decodeInput(
        map['correctedValueText'],
        pulumi.decodeString,
      ),
      fieldName: pulumi.decodeObjectInput(
        map['fieldName'],
        GoogleCloudDocumentaiV1DocumentPageLayoutResponse.fromMap,
      ),
      fieldValue: pulumi.decodeObjectInput(
        map['fieldValue'],
        GoogleCloudDocumentaiV1DocumentPageLayoutResponse.fromMap,
      ),
      nameDetectedLanguages: pulumi.decodeInput(
        map['nameDetectedLanguages'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageDetectedLanguageResponse.fromMap,
        ),
      ),
      provenance: pulumi.decodeObjectInput(
        map['provenance'],
        GoogleCloudDocumentaiV1DocumentProvenanceResponse.fromMap,
      ),
      valueDetectedLanguages: pulumi.decodeInput(
        map['valueDetectedLanguages'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageDetectedLanguageResponse.fromMap,
        ),
      ),
      valueType: pulumi.decodeInput(map['valueType'], pulumi.decodeString),
    );
  }
}
