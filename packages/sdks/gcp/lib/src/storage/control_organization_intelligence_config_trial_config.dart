// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ControlOrganizationIntelligenceConfigTrialConfig({
  /// (Output)
  /// The time at which the trial expires.
  final pulumi.Input<String?>? expireTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expireTime': ?expireTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expireTime: pulumi.decodeOptionalInput(
        map['expireTime'],
        pulumi.decodeString,
      ),
    );
  }
}
