// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_metadata.dart';

/// Specifies how to handle de-identification of a FHIR store.
class const FhirConfig({
  /// The behaviour for handling FHIR extensions that aren't otherwise specified for de-identification. If true, all extensions are preserved during de-identification by default. If false or unspecified, all extensions are removed during de-identification by default.
  final pulumi.Input<bool?>? defaultKeepExtensions,

  /// Specifies FHIR paths to match and how to transform them. Any field that is not matched by a FieldMetadata is passed through to the output dataset unmodified. All extensions will be processed according to `default_keep_extensions`.
  final pulumi.Input<List<FieldMetadata>?>? fieldMetadataList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultKeepExtensions': ?defaultKeepExtensions,
      'fieldMetadataList':
          ?pulumi.Input.mapOptionalInputValue<
            List<FieldMetadata>,
            List<Map<String, dynamic>>
          >(
            fieldMetadataList,
            (value) =>
                pulumi.Input.encodeList<FieldMetadata, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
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
        (value) => pulumi.decodeObjectList(value, FieldMetadata.fromMap),
      ),
    );
  }
}
