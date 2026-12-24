// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_integration_entries_result_confidence.dart';
import 'get_zero_trust_dlp_integration_entries_result_pattern.dart';
import 'get_zero_trust_dlp_integration_entries_result_variant.dart';

class const GetZeroTrustDlpIntegrationEntriesResult({
  /// For `type: exactData`: Only applies to custom word lists.
  /// Determines if the words should be matched in a case-sensitive manner
  /// Cannot be set to false if secret is true
  required final pulumi.Input<bool> caseSensitive,
  required final pulumi.Input<GetZeroTrustDlpIntegrationEntriesResultConfidence>
  confidence,
  required final pulumi.Input<String> createdAt,

  /// For `type: predefined`: Whether this entry is deprecated for new use. This is computed from the static catalog and
  /// emitted only when true.
  required final pulumi.Input<bool> deprecated,

  /// For `type: customPromptTopic`: The optional description of the custom prompt topic entry.
  required final pulumi.Input<String> description,
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> name,
  required final pulumi.Input<GetZeroTrustDlpIntegrationEntriesResultPattern>
  pattern,
  required final pulumi.Input<String> profileId,
  required final pulumi.Input<bool> secret,

  /// Available values: "custom", "customPromptTopic", "predefined", "integration", "exactData", "documentFingerprint", "wordList".
  required final pulumi.Input<String> type,
  required final pulumi.Input<String> updatedAt,

  /// Available values: "empty", "uploading", "pending", "processing", "failed", "complete".
  required final pulumi.Input<String> uploadStatus,

  /// For `type: custom`: Validators this entry references, by id, at most 10. An empty list means the entry
  /// references none.
  ///
  /// Returned by the entry endpoints. Not returned on entries embedded in other responses, such
  /// as profiles.
  required final pulumi.Input<List<String>> validatorIds,

  /// For `type: predefined`: A Predefined AI prompt classification topic entry.
  required final pulumi.Input<GetZeroTrustDlpIntegrationEntriesResultVariant>
  variant,
  required final pulumi.Input<List<String>> wordLists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caseSensitive': caseSensitive,
      'confidence':
          pulumi.Input.mapInputValue<
            GetZeroTrustDlpIntegrationEntriesResultConfidence,
            Map<String, dynamic>
          >(confidence, (value) => value.toMap()),
      'createdAt': createdAt,
      'deprecated': deprecated,
      'description': description,
      'enabled': enabled,
      'id': id,
      'name': name,
      'pattern':
          pulumi.Input.mapInputValue<
            GetZeroTrustDlpIntegrationEntriesResultPattern,
            Map<String, dynamic>
          >(pattern, (value) => value.toMap()),
      'profileId': profileId,
      'secret': secret,
      'type': type,
      'updatedAt': updatedAt,
      'uploadStatus': uploadStatus,
      'validatorIds': validatorIds,
      'variant':
          pulumi.Input.mapInputValue<
            GetZeroTrustDlpIntegrationEntriesResultVariant,
            Map<String, dynamic>
          >(variant, (value) => value.toMap()),
      'wordLists': wordLists,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caseSensitive: pulumi.decodeInput(
        map['caseSensitive'],
        pulumi.decodeBool,
      ),
      confidence: pulumi.decodeObjectInput(
        map['confidence'],
        GetZeroTrustDlpIntegrationEntriesResultConfidence.fromMap,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      deprecated: pulumi.decodeInput(map['deprecated'], pulumi.decodeBool),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      pattern: pulumi.decodeObjectInput(
        map['pattern'],
        GetZeroTrustDlpIntegrationEntriesResultPattern.fromMap,
      ),
      profileId: pulumi.decodeInput(map['profileId'], pulumi.decodeString),
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeBool),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      uploadStatus: pulumi.decodeInput(
        map['uploadStatus'],
        pulumi.decodeString,
      ),
      validatorIds: pulumi.decodeInput(
        map['validatorIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      variant: pulumi.decodeObjectInput(
        map['variant'],
        GetZeroTrustDlpIntegrationEntriesResultVariant.fromMap,
      ),
      wordLists: pulumi.decodeInput(
        map['wordLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
