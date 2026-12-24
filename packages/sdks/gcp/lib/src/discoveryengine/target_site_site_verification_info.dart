// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TargetSiteSiteVerificationInfo({
  /// Site verification state indicating the ownership and validity.
  /// Possible values are: `VERIFIED`, `UNVERIFIED`, `EXEMPTED`.
  final pulumi.Input<String?>? siteVerificationState,

  /// Latest site verification time.
  final pulumi.Input<String?>? verifyTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'siteVerificationState': ?siteVerificationState,
      'verifyTime': ?verifyTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      siteVerificationState: pulumi.decodeOptionalInput(
        map['siteVerificationState'],
        pulumi.decodeString,
      ),
      verifyTime: pulumi.decodeOptionalInput(
        map['verifyTime'],
        pulumi.decodeString,
      ),
    );
  }
}
