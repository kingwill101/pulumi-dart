// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sdk_bug_response.dart';

/// The version of the SDK used to run the job.
class const SdkVersionResponse({
  /// Known bugs found in this SDK version.
  required final pulumi.Input<List<SdkBugResponse>> bugs,

  /// The support status for this SDK version.
  required final pulumi.Input<String> sdkSupportStatus,

  /// The version of the SDK used to run the job.
  required final pulumi.Input<String> version,

  /// A readable string describing the version of the SDK.
  required final pulumi.Input<String> versionDisplayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bugs':
          pulumi.Input.mapInputValue<
            List<SdkBugResponse>,
            List<Map<String, dynamic>>
          >(
            bugs,
            (value) =>
                pulumi.Input.encodeList<SdkBugResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sdkSupportStatus': sdkSupportStatus,
      'version': version,
      'versionDisplayName': versionDisplayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bugs: pulumi.decodeInput(
        map['bugs'],
        (value) => pulumi.decodeObjectList(value, SdkBugResponse.fromMap),
      ),
      sdkSupportStatus: pulumi.decodeInput(
        map['sdkSupportStatus'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
      versionDisplayName: pulumi.decodeInput(
        map['versionDisplayName'],
        pulumi.decodeString,
      ),
    );
  }
}
