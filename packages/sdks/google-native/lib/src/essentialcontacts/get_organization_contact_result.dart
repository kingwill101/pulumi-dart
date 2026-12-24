// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOrganizationContact.
class const GetOrganizationContactResult({
  /// The email address to send notifications to. The email address does not need to be a Google Account.
  final String? email,

  /// The preferred language for notifications, as a ISO 639-1 language code. See [Supported languages](https://cloud.google.com/resource-manager/docs/managing-notification-contacts#supported-languages) for a list of supported languages.
  final String? languageTag,

  /// The identifier for the contact. Format: {resource_type}/{resource_id}/contacts/{contact_id}
  final String? name,

  /// The categories of notifications that the contact will receive communications for.
  final List<String>? notificationCategorySubscriptions,

  /// The last time the validation_state was updated, either manually or automatically. A contact is considered stale if its validation state was updated more than 1 year ago.
  final String? validateTime,

  /// The validity of the contact. A contact is considered valid if it is the correct recipient for notifications for a particular resource.
  final String? validationState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': ?email,
      'languageTag': ?languageTag,
      'name': ?name,
      'notificationCategorySubscriptions': ?notificationCategorySubscriptions,
      'validateTime': ?validateTime,
      'validationState': ?validationState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      languageTag: pulumi.decodeOptional(
        map['languageTag'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notificationCategorySubscriptions: pulumi.decodeOptional(
        map['notificationCategorySubscriptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      validateTime: pulumi.decodeOptional(
        map['validateTime'],
        pulumi.decodeString,
      ),
      validationState: pulumi.decodeOptional(
        map['validationState'],
        pulumi.decodeString,
      ),
    );
  }
}
