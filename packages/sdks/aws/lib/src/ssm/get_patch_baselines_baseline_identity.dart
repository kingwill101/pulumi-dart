// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPatchBaselinesBaselineIdentity({
  /// Description of the patch baseline.
  required final pulumi.Input<String> baselineDescription,

  /// ID of the patch baseline.
  required final pulumi.Input<String> baselineId,

  /// Name of the patch baseline.
  required final pulumi.Input<String> baselineName,

  /// Indicates whether this is the default baseline. AWS Systems Manager supports creating multiple default patch baselines. For example, you can create a default patch baseline for each operating system.
  required final pulumi.Input<bool> defaultBaseline,

  /// Operating system the patch baseline applies to.
  required final pulumi.Input<String> operatingSystem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baselineDescription': baselineDescription,
      'baselineId': baselineId,
      'baselineName': baselineName,
      'defaultBaseline': defaultBaseline,
      'operatingSystem': operatingSystem,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baselineDescription: pulumi.decodeInput(
        map['baselineDescription'],
        pulumi.decodeString,
      ),
      baselineId: pulumi.decodeInput(map['baselineId'], pulumi.decodeString),
      baselineName: pulumi.decodeInput(
        map['baselineName'],
        pulumi.decodeString,
      ),
      defaultBaseline: pulumi.decodeInput(
        map['defaultBaseline'],
        pulumi.decodeBool,
      ),
      operatingSystem: pulumi.decodeInput(
        map['operatingSystem'],
        pulumi.decodeString,
      ),
    );
  }
}
