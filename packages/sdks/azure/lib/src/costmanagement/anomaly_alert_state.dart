// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AnomalyAlert resources.
class const AnomalyAlertState({
  /// The display name which should be used for this Cost Anomaly Alert.
  final pulumi.Input<String?>? displayName,

  /// Specifies a list of email addresses which the Anomaly Alerts are send to.
  final pulumi.Input<List<String>?>? emailAddresses,

  /// The email subject of the Cost Anomaly Alerts. Maximum length of the subject is 50.
  final pulumi.Input<String?>? emailSubject,

  /// The message of the Cost Anomaly Alert. Maximum length of the message is 100.
  final pulumi.Input<String?>? message,

  /// The name which should be used for this Cost Anomaly Alert. Changing this forces a new resource to be created. The name can contain only lowercase letters, numbers and hyphens.
  final pulumi.Input<String?>? name,

  /// The email address of the point of contact that should get the unsubscribe requests and notification emails.
  final pulumi.Input<String?>? notificationEmail,

  /// The ID of the Subscription this Cost Anomaly Alert is scoped to. Changing this forces a new resource to be created. When not supplied this defaults to the subscription configured in the provider.
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'emailAddresses': ?emailAddresses,
      'emailSubject': ?emailSubject,
      'message': ?message,
      'name': ?name,
      'notificationEmail': ?notificationEmail,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      emailAddresses: pulumi.decodeOptionalInput(
        map['emailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      emailSubject: pulumi.decodeOptionalInput(
        map['emailSubject'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notificationEmail: pulumi.decodeOptionalInput(
        map['notificationEmail'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
