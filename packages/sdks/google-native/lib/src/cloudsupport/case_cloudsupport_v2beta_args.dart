// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'actor_cloudsupport_v2beta.dart';
import 'case_classification_cloudsupport_v2beta.dart';
import 'case_priority_cloudsupport_v2beta.dart';
import 'case_severity.dart';

/// {@template pulumi_cloudsupport_v2beta_case_cloudsupport_v2beta_args_doc}
/// The set of arguments for Case.
/// {@endtemplate}
/// {@macro pulumi_cloudsupport_v2beta_case_cloudsupport_v2beta_args_doc}
class const CaseCloudsupportV2betaArgs({
  /// The issue classification applicable to this case.
  final pulumi.Input<CaseClassificationCloudsupportV2beta?>? classification,

  /// A user-supplied email address to send case update notifications for. This should only be used in BYOID flows, where we cannot infer the user's email address directly from their EUCs.
  final pulumi.Input<String?>? contactEmail,

  /// The user who created the case. Note: The name and email will be obfuscated if the case was created by Google Support.
  final pulumi.Input<ActorCloudsupportV2beta?>? creator,

  /// A broad description of the issue.
  final pulumi.Input<String?>? description,

  /// The short summary of the issue reported in this case.
  final pulumi.Input<String?>? displayName,

  /// Whether the case is currently escalated.
  final pulumi.Input<bool?>? escalated,

  /// The language the user has requested to receive support in. This should be a BCP 47 language code (e.g., `"en"`, `"zh-CN"`, `"zh-TW"`, `"ja"`, `"ko"`). If no language or an unsupported language is specified, this field defaults to English (en). Language selection during case creation may affect your available support options. For a list of supported languages and their support working hours, see: https://cloud.google.com/support/docs/language-working-hours
  final pulumi.Input<String?>? languageCode,

  /// The resource name for the case.
  final pulumi.Input<String?>? name,

  /// The priority of this case.
  final pulumi.Input<CasePriorityCloudsupportV2beta?>? priority,

  /// REMOVED. The severity of this case. Use priority instead.
  final pulumi.Input<CaseSeverity?>? severity,

  /// The email addresses to receive updates on this case.
  final pulumi.Input<List<String>?>? subscriberEmailAddresses,

  /// Whether this case was created for internal API testing and should not be acted on by the support team.
  final pulumi.Input<bool?>? testCase,

  /// The timezone of the user who created the support case. It should be in a format IANA recognizes: https://www.iana.org/time-zones. There is no additional validation done by the API.
  final pulumi.Input<String?>? timeZone,
  required final pulumi.Input<String> v2betaId1,
  required final pulumi.Input<String> v2betumId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classification':
          ?pulumi.Input.mapOptionalInputValue<
            CaseClassificationCloudsupportV2beta,
            Map<String, dynamic>
          >(classification, (value) => value.toMap()),
      'contactEmail': ?contactEmail,
      'creator':
          ?pulumi.Input.mapOptionalInputValue<
            ActorCloudsupportV2beta,
            Map<String, dynamic>
          >(creator, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'escalated': ?escalated,
      'languageCode': ?languageCode,
      'name': ?name,
      'priority':
          ?pulumi.Input.mapOptionalInputValue<
            CasePriorityCloudsupportV2beta,
            String
          >(priority, (value) => value.wireValue),
      'severity': ?pulumi.Input.mapOptionalInputValue<CaseSeverity, String>(
        severity,
        (value) => value.wireValue,
      ),
      'subscriberEmailAddresses': ?subscriberEmailAddresses,
      'testCase': ?testCase,
      'timeZone': ?timeZone,
      'v2betaId1': v2betaId1,
      'v2betumId': v2betumId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classification: pulumi.decodeOptionalObjectInput(
        map['classification'],
        CaseClassificationCloudsupportV2beta.fromMap,
      ),
      contactEmail: pulumi.decodeOptionalInput(
        map['contactEmail'],
        pulumi.decodeString,
      ),
      creator: pulumi.decodeOptionalObjectInput(
        map['creator'],
        ActorCloudsupportV2beta.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      escalated: pulumi.decodeOptionalInput(
        map['escalated'],
        pulumi.decodeBool,
      ),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeEnumOptionalInput(
        map['priority'],
        CasePriorityCloudsupportV2beta.fromValue,
      ),
      severity: pulumi.decodeEnumOptionalInput(
        map['severity'],
        CaseSeverity.fromValue,
      ),
      subscriberEmailAddresses: pulumi.decodeOptionalInput(
        map['subscriberEmailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      testCase: pulumi.decodeOptionalInput(map['testCase'], pulumi.decodeBool),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
      v2betaId1: pulumi.decodeInput(map['v2betaId1'], pulumi.decodeString),
      v2betumId: pulumi.decodeInput(map['v2betumId'], pulumi.decodeString),
    );
  }
}
