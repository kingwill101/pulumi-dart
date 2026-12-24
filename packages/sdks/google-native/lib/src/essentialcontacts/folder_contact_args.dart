// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'folder_contact_notification_category_subscriptions_item.dart';
import 'folder_contact_validation_state.dart';

/// {@template pulumi_essentialcontacts_v1_folder_contact_args_doc}
/// The set of arguments for FolderContact.
/// {@endtemplate}
/// {@macro pulumi_essentialcontacts_v1_folder_contact_args_doc}
class const FolderContactArgs({
  /// The email address to send notifications to. The email address does not need to be a Google Account.
  required final pulumi.Input<String> email,
  required final pulumi.Input<String> folderId,

  /// The preferred language for notifications, as a ISO 639-1 language code. See [Supported languages](https://cloud.google.com/resource-manager/docs/managing-notification-contacts#supported-languages) for a list of supported languages.
  required final pulumi.Input<String> languageTag,

  /// The categories of notifications that the contact will receive communications for.
  required final pulumi.Input<
    List<FolderContactNotificationCategorySubscriptionsItem>
  >
  notificationCategorySubscriptions,

  /// The last time the validation_state was updated, either manually or automatically. A contact is considered stale if its validation state was updated more than 1 year ago.
  final pulumi.Input<String?>? validateTime,

  /// The validity of the contact. A contact is considered valid if it is the correct recipient for notifications for a particular resource.
  final pulumi.Input<FolderContactValidationState?>? validationState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'folderId': folderId,
      'languageTag': languageTag,
      'notificationCategorySubscriptions':
          pulumi.Input.mapInputValue<
            List<FolderContactNotificationCategorySubscriptionsItem>,
            List<String>
          >(
            notificationCategorySubscriptions,
            (value) =>
                pulumi.Input.encodeList<
                  FolderContactNotificationCategorySubscriptionsItem,
                  String
                >(value, (value) => value.wireValue),
          ),
      'validateTime': ?validateTime,
      'validationState':
          ?pulumi.Input.mapOptionalInputValue<
            FolderContactValidationState,
            String
          >(validationState, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      folderId: pulumi.decodeInput(map['folderId'], pulumi.decodeString),
      languageTag: pulumi.decodeInput(map['languageTag'], pulumi.decodeString),
      notificationCategorySubscriptions: pulumi.decodeInput(
        map['notificationCategorySubscriptions'],
        (value) => pulumi.decodeEnumList(
          value,
          FolderContactNotificationCategorySubscriptionsItem.fromValue,
        ),
      ),
      validateTime: pulumi.decodeOptionalInput(
        map['validateTime'],
        pulumi.decodeString,
      ),
      validationState: pulumi.decodeEnumOptionalInput(
        map['validationState'],
        FolderContactValidationState.fromValue,
      ),
    );
  }
}
