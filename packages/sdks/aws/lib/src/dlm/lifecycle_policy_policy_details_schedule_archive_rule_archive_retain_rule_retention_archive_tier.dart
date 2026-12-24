// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LifecyclePolicyPolicyDetailsScheduleArchiveRuleArchiveRetainRuleRetentionArchiveTier({
  final pulumi.Input<int?>? count,
  final pulumi.Input<int?>? interval,
  final pulumi.Input<String?>? intervalUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'interval': ?interval,
      'intervalUnit': ?intervalUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      intervalUnit: pulumi.decodeOptionalInput(
        map['intervalUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
