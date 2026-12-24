// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_key_restrictions_android_key_restrictions_allowed_application.dart';

class const ApiKeyRestrictionsAndroidKeyRestrictions({
  /// A list of Android applications that are allowed to make API calls with this key.
  required final pulumi.Input<
    List<ApiKeyRestrictionsAndroidKeyRestrictionsAllowedApplication>
  >
  allowedApplications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedApplications':
          pulumi.Input.mapInputValue<
            List<ApiKeyRestrictionsAndroidKeyRestrictionsAllowedApplication>,
            List<Map<String, dynamic>>
          >(
            allowedApplications,
            (value) =>
                pulumi.Input.encodeList<
                  ApiKeyRestrictionsAndroidKeyRestrictionsAllowedApplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedApplications: pulumi.decodeInput(
        map['allowedApplications'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiKeyRestrictionsAndroidKeyRestrictionsAllowedApplication.fromMap,
        ),
      ),
    );
  }
}
