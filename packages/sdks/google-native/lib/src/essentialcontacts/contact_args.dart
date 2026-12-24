// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_notification_category_subscriptions_item.dart';
import 'contact_validation_state.dart';

/// {@template pulumi_essentialcontacts_v1_contact_args_doc}
/// The set of arguments for Contact.
/// {@endtemplate}
/// {@macro pulumi_essentialcontacts_v1_contact_args_doc}
class const ContactArgs({
  /// The email address to send notifications to. The email address does not need to be a Google Account.
  required final pulumi.Input<String> email,

  /// The preferred language for notifications, as a ISO 639-1 language code. See [Supported languages](https://cloud.google.com/resource-manager/docs/managing-notification-contacts#supported-languages) for a list of supported languages.
  required final pulumi.Input<String> languageTag,

  /// The categories of notifications that the contact will receive communications for.
  required final pulumi.Input<
    List<ContactNotificationCategorySubscriptionsItem>
  >
  notificationCategorySubscriptions,
  final pulumi.Input<String?>? project,

  /// The last time the validation_state was updated, either manually or automatically. A contact is considered stale if its validation state was updated more than 1 year ago.
  final pulumi.Input<String?>? validateTime,

  /// The validity of the contact. A contact is considered valid if it is the correct recipient for notifications for a particular resource.
  final pulumi.Input<ContactValidationState?>? validationState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'languageTag': languageTag,
      'notificationCategorySubscriptions':
          pulumi.Input.mapInputValue<
            List<ContactNotificationCategorySubscriptionsItem>,
            List<String>
          >(
            notificationCategorySubscriptions,
            (value) =>
                pulumi.Input.encodeList<
                  ContactNotificationCategorySubscriptionsItem,
                  String
                >(value, (value) => value.wireValue),
          ),
      'project': ?project,
      'validateTime': ?validateTime,
      'validationState':
          ?pulumi.Input.mapOptionalInputValue<ContactValidationState, String>(
            validationState,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      languageTag: pulumi.decodeInput(map['languageTag'], pulumi.decodeString),
      notificationCategorySubscriptions: pulumi.decodeInput(
        map['notificationCategorySubscriptions'],
        (value) => pulumi.decodeEnumList(
          value,
          ContactNotificationCategorySubscriptionsItem.fromValue,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      validateTime: pulumi.decodeOptionalInput(
        map['validateTime'],
        pulumi.decodeString,
      ),
      validationState: pulumi.decodeEnumOptionalInput(
        map['validationState'],
        ContactValidationState.fromValue,
      ),
    );
  }
}
