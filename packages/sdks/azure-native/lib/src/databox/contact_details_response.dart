// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notification_preference_response.dart';

/// Contact Details.
class const ContactDetailsResponse({
  /// Contact name of the person.
  required final pulumi.Input<String> contactName,

  /// List of Email-ids to be notified about job progress.
  required final pulumi.Input<List<String>> emailList,

  /// Mobile number of the contact person.
  final pulumi.Input<String?>? mobile,

  /// Notification preference for a job stage.
  final pulumi.Input<List<NotificationPreferenceResponse>?>?
  notificationPreference,

  /// Phone number of the contact person.
  required final pulumi.Input<String> phone,

  /// Phone extension number of the contact person.
  final pulumi.Input<String?>? phoneExtension,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactName': contactName,
      'emailList': emailList,
      'mobile': ?mobile,
      'notificationPreference':
          ?pulumi.Input.mapOptionalInputValue<
            List<NotificationPreferenceResponse>,
            List<Map<String, dynamic>>
          >(
            notificationPreference,
            (value) =>
                pulumi.Input.encodeList<
                  NotificationPreferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'phone': phone,
      'phoneExtension': ?phoneExtension,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactName: pulumi.decodeInput(map['contactName'], pulumi.decodeString),
      emailList: pulumi.decodeInput(
        map['emailList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mobile: pulumi.decodeOptionalInput(map['mobile'], pulumi.decodeString),
      notificationPreference: pulumi.decodeOptionalInput(
        map['notificationPreference'],
        (value) => pulumi.decodeObjectList(
          value,
          NotificationPreferenceResponse.fromMap,
        ),
      ),
      phone: pulumi.decodeInput(map['phone'], pulumi.decodeString),
      phoneExtension: pulumi.decodeOptionalInput(
        map['phoneExtension'],
        pulumi.decodeString,
      ),
    );
  }
}
