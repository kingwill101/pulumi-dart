// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_predefined_profile_entry.dart';

/// Result data returned by getZeroTrustDlpPredefinedProfile.
class const GetZeroTrustDlpPredefinedProfileResult({
  final String? accountId,
  final bool? aiContextEnabled,
  final int? allowedMatchCount,
  final String? confidenceThreshold,

  /// Entries to enable for this predefined profile. Any entries not provided will be disabled.
  final List<String>? enabledEntries,

  /// This field has been deprecated for `enabledEntries`.
  final List<GetZeroTrustDlpPredefinedProfileEntry>? entries,

  /// The ID of this resource.
  final String? id,

  /// The name of the predefined profile.
  final String? name,
  final bool? ocrEnabled,

  /// Whether this profile can be accessed by anyone.
  final bool? openAccess,
  final String? profileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'aiContextEnabled': ?aiContextEnabled,
      'allowedMatchCount': ?allowedMatchCount,
      'confidenceThreshold': ?confidenceThreshold,
      'enabledEntries': ?enabledEntries,
      'entries': ?switch (entries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDlpPredefinedProfileEntry,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'ocrEnabled': ?ocrEnabled,
      'openAccess': ?openAccess,
      'profileId': ?profileId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      aiContextEnabled: pulumi.decodeOptional(
        map['aiContextEnabled'],
        pulumi.decodeBool,
      ),
      allowedMatchCount: pulumi.decodeOptional(
        map['allowedMatchCount'],
        pulumi.decodeInt,
      ),
      confidenceThreshold: pulumi.decodeOptional(
        map['confidenceThreshold'],
        pulumi.decodeString,
      ),
      enabledEntries: pulumi.decodeOptional(
        map['enabledEntries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      entries: pulumi.decodeOptional(
        map['entries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpPredefinedProfileEntry.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ocrEnabled: pulumi.decodeOptional(map['ocrEnabled'], pulumi.decodeBool),
      openAccess: pulumi.decodeOptional(map['openAccess'], pulumi.decodeBool),
      profileId: pulumi.decodeOptional(map['profileId'], pulumi.decodeString),
    );
  }
}
