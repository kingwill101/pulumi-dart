// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_custom_profile_context_awareness.dart';
import 'get_zero_trust_dlp_custom_profile_entry.dart';
import 'get_zero_trust_dlp_custom_profile_sensitivity_level.dart';
import 'get_zero_trust_dlp_custom_profile_shared_entry.dart';

/// Result data returned by getZeroTrustDlpCustomProfile.
class const GetZeroTrustDlpCustomProfileResult({
  final String? accountId,
  final bool? aiContextEnabled,

  /// For `type: custom`: Related DLP policies will trigger when the match count exceeds the number set.
  final int? allowedMatchCount,

  /// Available values: "low", "medium", "high", "veryHigh".
  final String? confidenceThreshold,

  /// For `type: custom`: Scan the context of predefined entries to only return matches surrounded by keywords.
  final GetZeroTrustDlpCustomProfileContextAwareness? contextAwareness,

  /// For `type: custom`: When the profile was created.
  final String? createdAt,

  /// For `type: custom`: Data classes associated with this profile.
  final List<String>? dataClasses,

  /// For `type: custom`: Data tags associated with this profile.
  final List<String>? dataTags,

  /// For `type: custom` or `type: integration`: The description of the profile.
  final String? description,
  final List<GetZeroTrustDlpCustomProfileEntry>? entries,

  /// The ID of this resource.
  final String? id,
  final String? integrationId,

  /// For `type: custom`: The name of the profile.
  final String? name,
  final bool? ocrEnabled,
  final bool? openAccess,
  final String? profileId,
  final List<GetZeroTrustDlpCustomProfileSensitivityLevel>? sensitivityLevels,
  final List<GetZeroTrustDlpCustomProfileSharedEntry>? sharedEntries,
  final String? type,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'aiContextEnabled': ?aiContextEnabled,
      'allowedMatchCount': ?allowedMatchCount,
      'confidenceThreshold': ?confidenceThreshold,
      'contextAwareness': ?contextAwareness?.toMap(),
      'createdAt': ?createdAt,
      'dataClasses': ?dataClasses,
      'dataTags': ?dataTags,
      'description': ?description,
      'entries': ?switch (entries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDlpCustomProfileEntry,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'integrationId': ?integrationId,
      'name': ?name,
      'ocrEnabled': ?ocrEnabled,
      'openAccess': ?openAccess,
      'profileId': ?profileId,
      'sensitivityLevels': ?switch (sensitivityLevels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDlpCustomProfileSensitivityLevel,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sharedEntries': ?switch (sharedEntries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDlpCustomProfileSharedEntry,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
      'updatedAt': ?updatedAt,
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
      contextAwareness: pulumi.decodeNullableObject(
        map['contextAwareness'],
        GetZeroTrustDlpCustomProfileContextAwareness.fromMap,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      dataClasses: pulumi.decodeOptional(
        map['dataClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataTags: pulumi.decodeOptional(
        map['dataTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      entries: pulumi.decodeOptional(
        map['entries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpCustomProfileEntry.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      integrationId: pulumi.decodeOptional(
        map['integrationId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ocrEnabled: pulumi.decodeOptional(map['ocrEnabled'], pulumi.decodeBool),
      openAccess: pulumi.decodeOptional(map['openAccess'], pulumi.decodeBool),
      profileId: pulumi.decodeOptional(map['profileId'], pulumi.decodeString),
      sensitivityLevels: pulumi.decodeOptional(
        map['sensitivityLevels'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpCustomProfileSensitivityLevel.fromMap,
        ),
      ),
      sharedEntries: pulumi.decodeOptional(
        map['sharedEntries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpCustomProfileSharedEntry.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
