// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'android_application_response.dart';

/// The Android apps that are allowed to use the key.
class const AndroidKeyRestrictionsResponse({
  /// A list of Android applications that are allowed to make API calls with this key.
  required final pulumi.Input<List<AndroidApplicationResponse>>
  allowedApplications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedApplications':
          pulumi.Input.mapInputValue<
            List<AndroidApplicationResponse>,
            List<Map<String, dynamic>>
          >(
            allowedApplications,
            (value) =>
                pulumi.Input.encodeList<
                  AndroidApplicationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedApplications: pulumi.decodeInput(
        map['allowedApplications'],
        (value) =>
            pulumi.decodeObjectList(value, AndroidApplicationResponse.fromMap),
      ),
    );
  }
}
