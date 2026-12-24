// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'actor_response_cloudsupport_v2beta.dart';
import 'case_classification_response_cloudsupport_v2beta.dart';

/// Result data returned by getCase.
class const GetCaseCloudsupportV2betaResult({
  /// The issue classification applicable to this case.
  final CaseClassificationResponseCloudsupportV2beta? classification,

  /// A user-supplied email address to send case update notifications for. This should only be used in BYOID flows, where we cannot infer the user's email address directly from their EUCs.
  final String? contactEmail,

  /// The time this case was created.
  final String? createTime,

  /// The user who created the case. Note: The name and email will be obfuscated if the case was created by Google Support.
  final ActorResponseCloudsupportV2beta? creator,

  /// A broad description of the issue.
  final String? description,

  /// The short summary of the issue reported in this case.
  final String? displayName,

  /// Whether the case is currently escalated.
  final bool? escalated,

  /// The language the user has requested to receive support in. This should be a BCP 47 language code (e.g., `"en"`, `"zh-CN"`, `"zh-TW"`, `"ja"`, `"ko"`). If no language or an unsupported language is specified, this field defaults to English (en). Language selection during case creation may affect your available support options. For a list of supported languages and their support working hours, see: https://cloud.google.com/support/docs/language-working-hours
  final String? languageCode,

  /// The resource name for the case.
  final String? name,

  /// The priority of this case.
  final String? priority,

  /// REMOVED. The severity of this case. Use priority instead.
  final String? severity,

  /// The current status of the support case.
  final String? state,

  /// The email addresses to receive updates on this case.
  final List<String>? subscriberEmailAddresses,

  /// Whether this case was created for internal API testing and should not be acted on by the support team.
  final bool? testCase,

  /// The timezone of the user who created the support case. It should be in a format IANA recognizes: https://www.iana.org/time-zones. There is no additional validation done by the API.
  final String? timeZone,

  /// The time this case was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classification': ?classification?.toMap(),
      'contactEmail': ?contactEmail,
      'createTime': ?createTime,
      'creator': ?creator?.toMap(),
      'description': ?description,
      'displayName': ?displayName,
      'escalated': ?escalated,
      'languageCode': ?languageCode,
      'name': ?name,
      'priority': ?priority,
      'severity': ?severity,
      'state': ?state,
      'subscriberEmailAddresses': ?subscriberEmailAddresses,
      'testCase': ?testCase,
      'timeZone': ?timeZone,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classification: pulumi.decodeNullableObject(
        map['classification'],
        CaseClassificationResponseCloudsupportV2beta.fromMap,
      ),
      contactEmail: pulumi.decodeOptional(
        map['contactEmail'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      creator: pulumi.decodeNullableObject(
        map['creator'],
        ActorResponseCloudsupportV2beta.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      escalated: pulumi.decodeOptional(map['escalated'], pulumi.decodeBool),
      languageCode: pulumi.decodeOptional(
        map['languageCode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeString),
      severity: pulumi.decodeOptional(map['severity'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      subscriberEmailAddresses: pulumi.decodeOptional(
        map['subscriberEmailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      testCase: pulumi.decodeOptional(map['testCase'], pulumi.decodeBool),
      timeZone: pulumi.decodeOptional(map['timeZone'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
