// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PatchDeploymentOneTimeSchedule({
  /// The desired patch job execution time. A timestamp in RFC3339 UTC "Zulu" format,
  /// accurate to nanoseconds. Example: "2014-10-02T15:01:23.045123456Z".
  required final pulumi.Input<String> executeTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'executeTime': executeTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executeTime: pulumi.decodeInput(map['executeTime'], pulumi.decodeString),
    );
  }
}
