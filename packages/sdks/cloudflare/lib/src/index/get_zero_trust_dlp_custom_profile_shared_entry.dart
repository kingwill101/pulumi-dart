// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_custom_profile_shared_entry_confidence.dart';
import 'get_zero_trust_dlp_custom_profile_shared_entry_pattern.dart';
import 'get_zero_trust_dlp_custom_profile_shared_entry_variant.dart';

class const GetZeroTrustDlpCustomProfileSharedEntry({
  /// For `type: exactData`: Only applies to custom word lists.
  /// Determines if the words should be matched in a case-sensitive manner
  /// Cannot be set to false if secret is true
  required final pulumi.Input<bool> caseSensitive,
  required final pulumi.Input<GetZeroTrustDlpCustomProfileSharedEntryConfidence>
  confidence,
  required final pulumi.Input<String> createdAt,

  /// For `type: predefined`: Whether this entry is deprecated for new use. This is computed from the static catalog and
  /// emitted only when true.
  required final pulumi.Input<bool> deprecated,

  /// For `type: customPromptTopic`: The optional description of the custom prompt topic entry.
  required final pulumi.Input<String> description,

  /// If true, scan the context of predefined entries to only return matches surrounded by keywords.
  required final pulumi.Input<bool> enabled,

  /// The ID of this resource.
  required final pulumi.Input<String> id,

  /// For `type: custom`: The name of the profile.
  required final pulumi.Input<String> name,
  required final pulumi.Input<GetZeroTrustDlpCustomProfileSharedEntryPattern>
  pattern,
  required final pulumi.Input<String> profileId,
  required final pulumi.Input<bool> secret,

  /// Available values: "custom", "customPromptTopic", "predefined", "integration", "exactData", "documentFingerprint", "wordList".
  required final pulumi.Input<String> type,
  required final pulumi.Input<String> updatedAt,

  /// For `type: custom`: Validators this entry references, by id, at most 10. An empty list means the entry
  /// references none.
  ///
  /// Returned by the entry endpoints. Not returned on entries embedded in other responses, such
  /// as profiles.
  required final pulumi.Input<List<String>> validatorIds,

  /// For `type: predefined`: A Predefined AI prompt classification topic entry.
  required final pulumi.Input<GetZeroTrustDlpCustomProfileSharedEntryVariant>
  variant,
  required final pulumi.Input<List<String>> wordLists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caseSensitive': caseSensitive,
      'confidence':
          pulumi.Input.mapInputValue<
            GetZeroTrustDlpCustomProfileSharedEntryConfidence,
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
            GetZeroTrustDlpCustomProfileSharedEntryPattern,
            Map<String, dynamic>
          >(pattern, (value) => value.toMap()),
      'profileId': profileId,
      'secret': secret,
      'type': type,
      'updatedAt': updatedAt,
      'validatorIds': validatorIds,
      'variant':
          pulumi.Input.mapInputValue<
            GetZeroTrustDlpCustomProfileSharedEntryVariant,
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
        GetZeroTrustDlpCustomProfileSharedEntryConfidence.fromMap,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      deprecated: pulumi.decodeInput(map['deprecated'], pulumi.decodeBool),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      pattern: pulumi.decodeObjectInput(
        map['pattern'],
        GetZeroTrustDlpCustomProfileSharedEntryPattern.fromMap,
      ),
      profileId: pulumi.decodeInput(map['profileId'], pulumi.decodeString),
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeBool),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      validatorIds: pulumi.decodeInput(
        map['validatorIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      variant: pulumi.decodeObjectInput(
        map['variant'],
        GetZeroTrustDlpCustomProfileSharedEntryVariant.fromMap,
      ),
      wordLists: pulumi.decodeInput(
        map['wordLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
