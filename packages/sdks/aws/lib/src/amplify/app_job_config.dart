// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppJobConfig({
  /// Size of the build instance. Valid values: `STANDARD_8GB`, `LARGE_16GB`, and `XLARGE_72GB`. Default: `STANDARD_8GB`.
  final pulumi.Input<String?>? buildComputeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'buildComputeType': ?buildComputeType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildComputeType: pulumi.decodeOptionalInput(
        map['buildComputeType'],
        pulumi.decodeString,
      ),
    );
  }
}
