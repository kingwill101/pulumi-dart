// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_notifications_managed_notification_account_contact_association_managed_notification_account_contact_association_args_doc}
/// The set of arguments for ManagedNotificationAccountContactAssociation.
/// {@endtemplate}
/// {@macro pulumi_notifications_managed_notification_account_contact_association_managed_notification_account_contact_association_args_doc}
class const ManagedNotificationAccountContactAssociationArgs({
  /// Unique value of an Account Contact Type to associate with the ManagedNotificationConfiguration. Valid values: `ACCOUNT_PRIMARY`, `ACCOUNT_ALTERNATE_BILLING`, `ACCOUNT_ALTERNATE_OPERATIONS`, `ACCOUNT_ALTERNATE_SECURITY`.
  required final pulumi.Input<String> contactIdentifier,

  /// ARN of the managed notification configuration to associate the account contact with.
  required final pulumi.Input<String> managedNotificationConfigurationArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactIdentifier': contactIdentifier,
      'managedNotificationConfigurationArn':
          managedNotificationConfigurationArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactIdentifier: pulumi.decodeInput(
        map['contactIdentifier'],
        pulumi.decodeString,
      ),
      managedNotificationConfigurationArn: pulumi.decodeInput(
        map['managedNotificationConfigurationArn'],
        pulumi.decodeString,
      ),
    );
  }
}
