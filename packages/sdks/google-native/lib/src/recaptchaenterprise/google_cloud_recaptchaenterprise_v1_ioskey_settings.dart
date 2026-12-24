// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_recaptchaenterprise_v1_apple_developer_id.dart';

/// Settings specific to keys that can be used by iOS apps.
class const GoogleCloudRecaptchaenterpriseV1IOSKeySettings({
  /// Optional. If set to true, allowed_bundle_ids are not enforced.
  final pulumi.Input<bool?>? allowAllBundleIds,

  /// Optional. iOS bundle ids of apps allowed to use the key. Example: 'com.companyname.productname.appname'
  final pulumi.Input<List<String>?>? allowedBundleIds,

  /// Optional. Apple Developer account details for the app that is protected by the reCAPTCHA Key. reCAPTCHA Enterprise leverages platform-specific checks like Apple App Attest and Apple DeviceCheck to protect your app from abuse. Providing these fields allows reCAPTCHA Enterprise to get a better assessment of the integrity of your app.
  final pulumi.Input<GoogleCloudRecaptchaenterpriseV1AppleDeveloperId?>?
  appleDeveloperId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAllBundleIds': ?allowAllBundleIds,
      'allowedBundleIds': ?allowedBundleIds,
      'appleDeveloperId':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRecaptchaenterpriseV1AppleDeveloperId,
            Map<String, dynamic>
          >(appleDeveloperId, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAllBundleIds: pulumi.decodeOptionalInput(
        map['allowAllBundleIds'],
        pulumi.decodeBool,
      ),
      allowedBundleIds: pulumi.decodeOptionalInput(
        map['allowedBundleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      appleDeveloperId: pulumi.decodeOptionalObjectInput(
        map['appleDeveloperId'],
        GoogleCloudRecaptchaenterpriseV1AppleDeveloperId.fromMap,
      ),
    );
  }
}
