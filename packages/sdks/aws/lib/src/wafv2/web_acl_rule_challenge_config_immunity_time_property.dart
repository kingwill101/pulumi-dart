// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleChallengeConfigImmunityTimeProperty({
  /// Immunity time in seconds (60-259200).
  final pulumi.Input<int?>? immunityTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'immunityTime': ?immunityTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      immunityTime: pulumi.decodeOptionalInput(
        map['immunityTime'],
        pulumi.decodeInt,
      ),
    );
  }
}
