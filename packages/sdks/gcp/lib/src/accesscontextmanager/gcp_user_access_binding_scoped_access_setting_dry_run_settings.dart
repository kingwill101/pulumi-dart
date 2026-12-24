// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GcpUserAccessBindingScopedAccessSettingDryRunSettings({
  /// Optional. Access level that a user must have to be granted access. Only one access level is supported, not multiple. This repeated field must have exactly one element. Example: "accessPolicies/9522/accessLevels/device_trusted"
  final pulumi.Input<String?>? accessLevels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accessLevels': ?accessLevels};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLevels: pulumi.decodeOptionalInput(
        map['accessLevels'],
        pulumi.decodeString,
      ),
    );
  }
}
