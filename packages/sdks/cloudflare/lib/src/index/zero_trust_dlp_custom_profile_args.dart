// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dlp_custom_profile_context_awareness.dart';
import 'zero_trust_dlp_custom_profile_entry.dart';
import 'zero_trust_dlp_custom_profile_sensitivity_level.dart';
import 'zero_trust_dlp_custom_profile_shared_entry.dart';

/// {@template pulumi_index_zero_trust_dlp_custom_profile_zero_trust_dlp_custom_profile_args_doc}
/// The set of arguments for ZeroTrustDlpCustomProfile.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_dlp_custom_profile_zero_trust_dlp_custom_profile_args_doc}
class const ZeroTrustDlpCustomProfileArgs({
  required final pulumi.Input<String> accountId,
  final pulumi.Input<bool?>? aiContextEnabled,

  /// Related DLP policies will trigger when the match count exceeds the number set.
  final pulumi.Input<int?>? allowedMatchCount,
  final pulumi.Input<String?>? confidenceThreshold,

  /// Scan the context of predefined entries to only return matches surrounded by keywords.
  final pulumi.Input<ZeroTrustDlpCustomProfileContextAwareness?>?
  contextAwareness,

  /// Data class IDs to associate with the profile.
  final pulumi.Input<List<String>?>? dataClasses,

  /// Data tag IDs to associate with the profile.
  final pulumi.Input<List<String>?>? dataTags,

  /// The description of the profile.
  final pulumi.Input<String?>? description,

  /// Custom entries from this profile.
  /// If this field is omitted, entries owned by this profile will not be changed.
  final pulumi.Input<List<ZeroTrustDlpCustomProfileEntry>?>? entries,
  required final pulumi.Input<String> name,
  final pulumi.Input<bool?>? ocrEnabled,

  /// Sensitivity levels to associate with the profile.
  final pulumi.Input<List<ZeroTrustDlpCustomProfileSensitivityLevel>?>?
  sensitivityLevels,

  /// Entries from other profiles (e.g. pre-defined Cloudflare profiles, or your Microsoft Information Protection profiles).
  final pulumi.Input<List<ZeroTrustDlpCustomProfileSharedEntry>?>?
  sharedEntries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'aiContextEnabled': ?aiContextEnabled,
      'allowedMatchCount': ?allowedMatchCount,
      'confidenceThreshold': ?confidenceThreshold,
      'contextAwareness':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDlpCustomProfileContextAwareness,
            Map<String, dynamic>
          >(contextAwareness, (value) => value.toMap()),
      'dataClasses': ?dataClasses,
      'dataTags': ?dataTags,
      'description': ?description,
      'entries':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDlpCustomProfileEntry>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDlpCustomProfileEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'ocrEnabled': ?ocrEnabled,
      'sensitivityLevels':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDlpCustomProfileSensitivityLevel>,
            List<Map<String, dynamic>>
          >(
            sensitivityLevels,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDlpCustomProfileSensitivityLevel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sharedEntries':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDlpCustomProfileSharedEntry>,
            List<Map<String, dynamic>>
          >(
            sharedEntries,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDlpCustomProfileSharedEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      aiContextEnabled: pulumi.decodeOptionalInput(
        map['aiContextEnabled'],
        pulumi.decodeBool,
      ),
      allowedMatchCount: pulumi.decodeOptionalInput(
        map['allowedMatchCount'],
        pulumi.decodeInt,
      ),
      confidenceThreshold: pulumi.decodeOptionalInput(
        map['confidenceThreshold'],
        pulumi.decodeString,
      ),
      contextAwareness: pulumi.decodeOptionalObjectInput(
        map['contextAwareness'],
        ZeroTrustDlpCustomProfileContextAwareness.fromMap,
      ),
      dataClasses: pulumi.decodeOptionalInput(
        map['dataClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataTags: pulumi.decodeOptionalInput(
        map['dataTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      entries: pulumi.decodeOptionalInput(
        map['entries'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDlpCustomProfileEntry.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ocrEnabled: pulumi.decodeOptionalInput(
        map['ocrEnabled'],
        pulumi.decodeBool,
      ),
      sensitivityLevels: pulumi.decodeOptionalInput(
        map['sensitivityLevels'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDlpCustomProfileSensitivityLevel.fromMap,
        ),
      ),
      sharedEntries: pulumi.decodeOptionalInput(
        map['sharedEntries'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDlpCustomProfileSharedEntry.fromMap,
        ),
      ),
    );
  }
}
