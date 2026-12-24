// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_recaptchaenterprise_v1_apple_developer_id_response.dart';

/// Settings specific to keys that can be used by iOS apps.
class const GoogleCloudRecaptchaenterpriseV1IOSKeySettingsResponse({
  /// Optional. If set to true, allowed_bundle_ids are not enforced.
  required final pulumi.Input<bool> allowAllBundleIds,

  /// Optional. iOS bundle ids of apps allowed to use the key. Example: 'com.companyname.productname.appname'
  required final pulumi.Input<List<String>> allowedBundleIds,

  /// Optional. Apple Developer account details for the app that is protected by the reCAPTCHA Key. reCAPTCHA Enterprise leverages platform-specific checks like Apple App Attest and Apple DeviceCheck to protect your app from abuse. Providing these fields allows reCAPTCHA Enterprise to get a better assessment of the integrity of your app.
  required final pulumi.Input<
    GoogleCloudRecaptchaenterpriseV1AppleDeveloperIdResponse
  >
  appleDeveloperId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAllBundleIds': allowAllBundleIds,
      'allowedBundleIds': allowedBundleIds,
      'appleDeveloperId':
          pulumi.Input.mapInputValue<
            GoogleCloudRecaptchaenterpriseV1AppleDeveloperIdResponse,
            Map<String, dynamic>
          >(appleDeveloperId, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAllBundleIds: pulumi.decodeInput(
        map['allowAllBundleIds'],
        pulumi.decodeBool,
      ),
      allowedBundleIds: pulumi.decodeInput(
        map['allowedBundleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      appleDeveloperId: pulumi.decodeObjectInput(
        map['appleDeveloperId'],
        GoogleCloudRecaptchaenterpriseV1AppleDeveloperIdResponse.fromMap,
      ),
    );
  }
}
