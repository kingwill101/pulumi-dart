// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_metadata_healthcare_v1beta1.dart';

/// Specifies how to handle de-identification of a FHIR store.
class const FhirConfigHealthcareV1beta1({
  /// The behaviour for handling FHIR extensions that aren't otherwise specified for de-identification. If true, all extensions are preserved during de-identification by default. If false or unspecified, all extensions are removed during de-identification by default.
  final pulumi.Input<bool?>? defaultKeepExtensions,

  /// Specifies FHIR paths to match and how to transform them. Any field that is not matched by a FieldMetadata is passed through to the output dataset unmodified. All extensions will be processed according to `default_keep_extensions`. If a field can be matched by more than one FieldMetadata, the first FieldMetadata.Action is applied.
  final pulumi.Input<List<FieldMetadataHealthcareV1beta1>?>? fieldMetadataList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultKeepExtensions': ?defaultKeepExtensions,
      'fieldMetadataList':
          ?pulumi.Input.mapOptionalInputValue<
            List<FieldMetadataHealthcareV1beta1>,
            List<Map<String, dynamic>>
          >(
            fieldMetadataList,
            (value) =>
                pulumi.Input.encodeList<
                  FieldMetadataHealthcareV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultKeepExtensions: pulumi.decodeOptionalInput(
        map['defaultKeepExtensions'],
        pulumi.decodeBool,
      ),
      fieldMetadataList: pulumi.decodeOptionalInput(
        map['fieldMetadataList'],
        (value) => pulumi.decodeObjectList(
          value,
          FieldMetadataHealthcareV1beta1.fromMap,
        ),
      ),
    );
  }
}
