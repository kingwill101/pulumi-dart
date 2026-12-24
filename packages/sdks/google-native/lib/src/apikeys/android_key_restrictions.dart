// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'android_application.dart';

/// The Android apps that are allowed to use the key.
class const AndroidKeyRestrictions({
  /// A list of Android applications that are allowed to make API calls with this key.
  final pulumi.Input<List<AndroidApplication>?>? allowedApplications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedApplications':
          ?pulumi.Input.mapOptionalInputValue<
            List<AndroidApplication>,
            List<Map<String, dynamic>>
          >(
            allowedApplications,
            (value) =>
                pulumi.Input.encodeList<
                  AndroidApplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedApplications: pulumi.decodeOptionalInput(
        map['allowedApplications'],
        (value) => pulumi.decodeObjectList(value, AndroidApplication.fromMap),
      ),
    );
  }
}
