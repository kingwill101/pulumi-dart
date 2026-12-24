// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sdk_version_sdk_support_status.dart';

/// The version of the SDK used to run the job.
class const SdkVersion({
  /// The support status for this SDK version.
  final pulumi.Input<SdkVersionSdkSupportStatus?>? sdkSupportStatus,

  /// The version of the SDK used to run the job.
  final pulumi.Input<String?>? version,

  /// A readable string describing the version of the SDK.
  final pulumi.Input<String?>? versionDisplayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sdkSupportStatus':
          ?pulumi.Input.mapOptionalInputValue<
            SdkVersionSdkSupportStatus,
            String
          >(sdkSupportStatus, (value) => value.wireValue),
      'version': ?version,
      'versionDisplayName': ?versionDisplayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sdkSupportStatus: pulumi.decodeEnumOptionalInput(
        map['sdkSupportStatus'],
        SdkVersionSdkSupportStatus.fromValue,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      versionDisplayName: pulumi.decodeOptionalInput(
        map['versionDisplayName'],
        pulumi.decodeString,
      ),
    );
  }
}
