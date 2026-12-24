// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionContentPolicyFailedToScanSupportedFileType({
  /// If set, the verdict will be returned to the user.
  /// Possible values: ["ALLOW", "BLOCK"]
  /// Possible values are: `ALLOW`, `BLOCK`.
  final pulumi.Input<String?>? returnVerdict,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'returnVerdict': ?returnVerdict};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      returnVerdict: pulumi.decodeOptionalInput(
        map['returnVerdict'],
        pulumi.decodeString,
      ),
    );
  }
}
