// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of UnusedAccessConfiguration
class const UnusedAccessConfigurationResponse({
  /// The specified access age in days for which to generate findings for unused access. For example, if you specify 90 days, the analyzer will generate findings for IAM entities within the accounts of the selected organization for any access that hasn't been used in 90 or more days since the analyzer's last scan. You can choose a value between 1 and 180 days.
  final pulumi.Input<int?>? unusedAccessAge,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'unusedAccessAge': ?unusedAccessAge};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      unusedAccessAge: pulumi.decodeOptionalInput(
        map['unusedAccessAge'],
        pulumi.decodeInt,
      ),
    );
  }
}
