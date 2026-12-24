// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dlp_predefined_entry_confidence.dart';
import 'zero_trust_dlp_predefined_entry_pattern.dart';
import 'zero_trust_dlp_predefined_entry_profile.dart';
import 'zero_trust_dlp_predefined_entry_variant.dart';

/// Input properties used for looking up and filtering ZeroTrustDlpPredefinedEntry resources.
class const ZeroTrustDlpPredefinedEntryState({
  final pulumi.Input<String?>? accountId,

  /// For `type: exactData`: Only applies to custom word lists.
  /// Determines if the words should be matched in a case-sensitive manner
  /// Cannot be set to false if secret is true
  final pulumi.Input<bool?>? caseSensitive,
  final pulumi.Input<ZeroTrustDlpPredefinedEntryConfidence?>? confidence,
  final pulumi.Input<String?>? createdAt,

  /// For `type: predefined`: Whether this entry is deprecated for new use. This is computed from the static catalog and
  /// emitted only when true.
  final pulumi.Input<bool?>? deprecated,

  /// For `type: customPromptTopic`: The optional description of the custom prompt topic entry.
  final pulumi.Input<String?>? description,
  final pulumi.Input<bool?>? enabled,
  final pulumi.Input<String?>? entryId,
  final pulumi.Input<String?>? name,
  final pulumi.Input<ZeroTrustDlpPredefinedEntryPattern?>? pattern,

  /// This field is not used as the owning profile.
  /// For predefined entries it is already set to a predefined profile.
  final pulumi.Input<String?>? profileId,
  final pulumi.Input<List<ZeroTrustDlpPredefinedEntryProfile>?>? profiles,
  final pulumi.Input<bool?>? secret,

  /// Available values: "custom", "customPromptTopic", "predefined", "integration", "exactData", "documentFingerprint", "wordList".
  final pulumi.Input<String?>? type,
  final pulumi.Input<String?>? updatedAt,

  /// Available values: "empty", "uploading", "pending", "processing", "failed", "complete".
  final pulumi.Input<String?>? uploadStatus,

  /// For `type: custom`: Validators this entry references, by id, at most 10. An empty list means the entry
  /// references none.
  ///
  /// Returned by the entry endpoints. Not returned on entries embedded in other responses, such
  /// as profiles.
  final pulumi.Input<List<String>?>? validatorIds,

  /// For `type: predefined`: A Predefined AI prompt classification topic entry.
  final pulumi.Input<ZeroTrustDlpPredefinedEntryVariant?>? variant,
  final pulumi.Input<List<String>?>? wordLists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'caseSensitive': ?caseSensitive,
      'confidence':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDlpPredefinedEntryConfidence,
            Map<String, dynamic>
          >(confidence, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'deprecated': ?deprecated,
      'description': ?description,
      'enabled': ?enabled,
      'entryId': ?entryId,
      'name': ?name,
      'pattern':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDlpPredefinedEntryPattern,
            Map<String, dynamic>
          >(pattern, (value) => value.toMap()),
      'profileId': ?profileId,
      'profiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDlpPredefinedEntryProfile>,
            List<Map<String, dynamic>>
          >(
            profiles,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDlpPredefinedEntryProfile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secret': ?secret,
      'type': ?type,
      'updatedAt': ?updatedAt,
      'uploadStatus': ?uploadStatus,
      'validatorIds': ?validatorIds,
      'variant':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDlpPredefinedEntryVariant,
            Map<String, dynamic>
          >(variant, (value) => value.toMap()),
      'wordLists': ?wordLists,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      caseSensitive: pulumi.decodeOptionalInput(
        map['caseSensitive'],
        pulumi.decodeBool,
      ),
      confidence: pulumi.decodeOptionalObjectInput(
        map['confidence'],
        ZeroTrustDlpPredefinedEntryConfidence.fromMap,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      deprecated: pulumi.decodeOptionalInput(
        map['deprecated'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      entryId: pulumi.decodeOptionalInput(map['entryId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pattern: pulumi.decodeOptionalObjectInput(
        map['pattern'],
        ZeroTrustDlpPredefinedEntryPattern.fromMap,
      ),
      profileId: pulumi.decodeOptionalInput(
        map['profileId'],
        pulumi.decodeString,
      ),
      profiles: pulumi.decodeOptionalInput(
        map['profiles'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDlpPredefinedEntryProfile.fromMap,
        ),
      ),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeBool),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      uploadStatus: pulumi.decodeOptionalInput(
        map['uploadStatus'],
        pulumi.decodeString,
      ),
      validatorIds: pulumi.decodeOptionalInput(
        map['validatorIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      variant: pulumi.decodeOptionalObjectInput(
        map['variant'],
        ZeroTrustDlpPredefinedEntryVariant.fromMap,
      ),
      wordLists: pulumi.decodeOptionalInput(
        map['wordLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
