// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'template_template_metadata_filter_version_selector.dart';
import 'template_template_metadata_multi_language_detection.dart';

class const TemplateTemplateMetadata({
  /// Indicates the custom error code set by the user to be returned to the end
  /// user if the LLM response trips Model Armor filters.
  final pulumi.Input<int?>? customLlmResponseSafetyErrorCode,

  /// Indicates the custom error message set by the user to be returned to the
  /// end user if the LLM response trips Model Armor filters.
  final pulumi.Input<String?>? customLlmResponseSafetyErrorMessage,

  /// Indicates the custom error code set by the user to be returned to the end
  /// user by the service extension if the prompt trips Model Armor filters.
  final pulumi.Input<int?>? customPromptSafetyErrorCode,

  /// Indicates the custom error message set by the user to be returned to the
  /// end user if the prompt trips Model Armor filters.
  final pulumi.Input<String?>? customPromptSafetyErrorMessage,

  /// Indicates whether the template is subject to data residency compliance. If
  /// true (default for new templates), the template is subject to data residency
  /// compliance. If false, the template bypasses data residency compliance
  /// checks. If unset, the value is determined by the API; templates created
  /// before data residency enforcement may report false.
  final pulumi.Input<bool?>? dataResidencyCompliant,

  /// Possible values:
  /// INSPECT_ONLY
  /// INSPECT_AND_BLOCK
  final pulumi.Input<String?>? enforcementType,

  /// Selects the filter version to use for this template. Set exactly one of
  /// 'alias' or 'version'.
  /// Structure is documented below.
  final pulumi.Input<TemplateTemplateMetadataFilterVersionSelector?>?
  filterVersionSelector,

  /// If true, partial detector failures should be ignored.
  final pulumi.Input<bool?>? ignorePartialInvocationFailures,

  /// If true, log sanitize operations.
  final pulumi.Input<bool?>? logSanitizeOperations,

  /// If true, log template crud operations.
  final pulumi.Input<bool?>? logTemplateOperations,

  /// Specifies the modalities to scan. If empty, only text modality will be
  /// scanned. Image screening is in Preview and is only supported in the `us`
  /// and `eu` multi-regions; regional endpoints such as `us-central1` do not
  /// support it.
  /// Possible values:
  /// MODALITY_TEXT
  /// MODALITY_IMAGE
  final pulumi.Input<List<String>?>? modalities,

  /// Metadata to enable multi language detection via template.
  /// Structure is documented below.
  final pulumi.Input<TemplateTemplateMetadataMultiLanguageDetection?>?
  multiLanguageDetection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customLlmResponseSafetyErrorCode': ?customLlmResponseSafetyErrorCode,
      'customLlmResponseSafetyErrorMessage':
          ?customLlmResponseSafetyErrorMessage,
      'customPromptSafetyErrorCode': ?customPromptSafetyErrorCode,
      'customPromptSafetyErrorMessage': ?customPromptSafetyErrorMessage,
      'dataResidencyCompliant': ?dataResidencyCompliant,
      'enforcementType': ?enforcementType,
      'filterVersionSelector':
          ?pulumi.Input.mapOptionalInputValue<
            TemplateTemplateMetadataFilterVersionSelector,
            Map<String, dynamic>
          >(filterVersionSelector, (value) => value.toMap()),
      'ignorePartialInvocationFailures': ?ignorePartialInvocationFailures,
      'logSanitizeOperations': ?logSanitizeOperations,
      'logTemplateOperations': ?logTemplateOperations,
      'modalities': ?modalities,
      'multiLanguageDetection':
          ?pulumi.Input.mapOptionalInputValue<
            TemplateTemplateMetadataMultiLanguageDetection,
            Map<String, dynamic>
          >(multiLanguageDetection, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customLlmResponseSafetyErrorCode: pulumi.decodeOptionalInput(
        map['customLlmResponseSafetyErrorCode'],
        pulumi.decodeInt,
      ),
      customLlmResponseSafetyErrorMessage: pulumi.decodeOptionalInput(
        map['customLlmResponseSafetyErrorMessage'],
        pulumi.decodeString,
      ),
      customPromptSafetyErrorCode: pulumi.decodeOptionalInput(
        map['customPromptSafetyErrorCode'],
        pulumi.decodeInt,
      ),
      customPromptSafetyErrorMessage: pulumi.decodeOptionalInput(
        map['customPromptSafetyErrorMessage'],
        pulumi.decodeString,
      ),
      dataResidencyCompliant: pulumi.decodeOptionalInput(
        map['dataResidencyCompliant'],
        pulumi.decodeBool,
      ),
      enforcementType: pulumi.decodeOptionalInput(
        map['enforcementType'],
        pulumi.decodeString,
      ),
      filterVersionSelector: pulumi.decodeOptionalObjectInput(
        map['filterVersionSelector'],
        TemplateTemplateMetadataFilterVersionSelector.fromMap,
      ),
      ignorePartialInvocationFailures: pulumi.decodeOptionalInput(
        map['ignorePartialInvocationFailures'],
        pulumi.decodeBool,
      ),
      logSanitizeOperations: pulumi.decodeOptionalInput(
        map['logSanitizeOperations'],
        pulumi.decodeBool,
      ),
      logTemplateOperations: pulumi.decodeOptionalInput(
        map['logTemplateOperations'],
        pulumi.decodeBool,
      ),
      modalities: pulumi.decodeOptionalInput(
        map['modalities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      multiLanguageDetection: pulumi.decodeOptionalObjectInput(
        map['multiLanguageDetection'],
        TemplateTemplateMetadataMultiLanguageDetection.fromMap,
      ),
    );
  }
}
