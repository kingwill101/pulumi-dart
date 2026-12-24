// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_contact_notification_category_subscriptions_item.dart';
import 'organization_contact_validation_state.dart';

/// {@template pulumi_essentialcontacts_v1_organization_contact_args_doc}
/// The set of arguments for OrganizationContact.
/// {@endtemplate}
/// {@macro pulumi_essentialcontacts_v1_organization_contact_args_doc}
class const OrganizationContactArgs({
  /// The email address to send notifications to. The email address does not need to be a Google Account.
  required final pulumi.Input<String> email,

  /// The preferred language for notifications, as a ISO 639-1 language code. See [Supported languages](https://cloud.google.com/resource-manager/docs/managing-notification-contacts#supported-languages) for a list of supported languages.
  required final pulumi.Input<String> languageTag,

  /// The categories of notifications that the contact will receive communications for.
  required final pulumi.Input<
    List<OrganizationContactNotificationCategorySubscriptionsItem>
  >
  notificationCategorySubscriptions,
  required final pulumi.Input<String> organizationId,

  /// The last time the validation_state was updated, either manually or automatically. A contact is considered stale if its validation state was updated more than 1 year ago.
  final pulumi.Input<String?>? validateTime,

  /// The validity of the contact. A contact is considered valid if it is the correct recipient for notifications for a particular resource.
  final pulumi.Input<OrganizationContactValidationState?>? validationState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'languageTag': languageTag,
      'notificationCategorySubscriptions':
          pulumi.Input.mapInputValue<
            List<OrganizationContactNotificationCategorySubscriptionsItem>,
            List<String>
          >(
            notificationCategorySubscriptions,
            (value) =>
                pulumi.Input.encodeList<
                  OrganizationContactNotificationCategorySubscriptionsItem,
                  String
                >(value, (value) => value.wireValue),
          ),
      'organizationId': organizationId,
      'validateTime': ?validateTime,
      'validationState':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationContactValidationState,
            String
          >(validationState, (value) => value.wireValue),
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
          OrganizationContactNotificationCategorySubscriptionsItem.fromValue,
        ),
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      validateTime: pulumi.decodeOptionalInput(
        map['validateTime'],
        pulumi.decodeString,
      ),
      validationState: pulumi.decodeEnumOptionalInput(
        map['validationState'],
        OrganizationContactValidationState.fromValue,
      ),
    );
  }
}
