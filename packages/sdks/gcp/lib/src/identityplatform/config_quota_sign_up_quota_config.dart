// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigQuotaSignUpQuotaConfig({
  /// A sign up APIs quota that customers can override temporarily. Value can be in between 1 and 1000.
  final pulumi.Input<int?>? quota,

  /// How long this quota will be active for. It is measurred in seconds, e.g., Example: "9.615s".
  final pulumi.Input<String?>? quotaDuration,

  /// When this quota will take affect.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'quota': ?quota,
      'quotaDuration': ?quotaDuration,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      quota: pulumi.decodeOptionalInput(map['quota'], pulumi.decodeInt),
      quotaDuration: pulumi.decodeOptionalInput(
        map['quotaDuration'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
