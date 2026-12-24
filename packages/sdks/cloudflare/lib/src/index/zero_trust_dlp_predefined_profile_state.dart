// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dlp_predefined_profile_entry.dart';

/// Input properties used for looking up and filtering ZeroTrustDlpPredefinedProfile resources.
class const ZeroTrustDlpPredefinedProfileState({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<bool?>? aiContextEnabled,
  final pulumi.Input<int?>? allowedMatchCount,
  final pulumi.Input<String?>? confidenceThreshold,
  final pulumi.Input<List<String>?>? enabledEntries,
  final pulumi.Input<List<ZeroTrustDlpPredefinedProfileEntry>?>? entries,

  /// The name of the predefined profile.
  final pulumi.Input<String?>? name,
  final pulumi.Input<bool?>? ocrEnabled,

  /// Whether this profile can be accessed by anyone.
  final pulumi.Input<bool?>? openAccess,
  final pulumi.Input<String?>? profileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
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
      'name': ?name,
      'ocrEnabled': ?ocrEnabled,
      'openAccess': ?openAccess,
      'profileId': ?profileId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ocrEnabled: pulumi.decodeOptionalInput(
        map['ocrEnabled'],
        pulumi.decodeBool,
      ),
      openAccess: pulumi.decodeOptionalInput(
        map['openAccess'],
        pulumi.decodeBool,
      ),
      profileId: pulumi.decodeOptionalInput(
        map['profileId'],
        pulumi.decodeString,
      ),
    );
  }
}
