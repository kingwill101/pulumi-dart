// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dlp_predefined_profile_entry.dart';

/// {@template pulumi_index_zero_trust_dlp_predefined_profile_zero_trust_dlp_predefined_profile_args_doc}
/// The set of arguments for ZeroTrustDlpPredefinedProfile.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_dlp_predefined_profile_zero_trust_dlp_predefined_profile_args_doc}
class const ZeroTrustDlpPredefinedProfileArgs({
  required final pulumi.Input<String> accountId,
  final pulumi.Input<bool?>? aiContextEnabled,
  final pulumi.Input<int?>? allowedMatchCount,
  final pulumi.Input<String?>? confidenceThreshold,
  final pulumi.Input<List<String>?>? enabledEntries,
  final pulumi.Input<List<ZeroTrustDlpPredefinedProfileEntry>?>? entries,
  final pulumi.Input<bool?>? ocrEnabled,
  required final pulumi.Input<String> profileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'aiContextEnabled': ?aiContextEnabled,
      'allowedMatchCount': ?allowedMatchCount,
      'confidenceThreshold': ?confidenceThreshold,
      'enabledEntries': ?enabledEntries,
      'entries':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDlpPredefinedProfileEntry>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDlpPredefinedProfileEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ocrEnabled': ?ocrEnabled,
      'profileId': profileId,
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
      enabledEntries: pulumi.decodeOptionalInput(
        map['enabledEntries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      entries: pulumi.decodeOptionalInput(
        map['entries'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDlpPredefinedProfileEntry.fromMap,
        ),
      ),
      ocrEnabled: pulumi.decodeOptionalInput(
        map['ocrEnabled'],
        pulumi.decodeBool,
      ),
      profileId: pulumi.decodeInput(map['profileId'], pulumi.decodeString),
    );
  }
}
