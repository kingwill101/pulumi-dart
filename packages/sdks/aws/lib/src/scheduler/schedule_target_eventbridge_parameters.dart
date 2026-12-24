// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduleTargetEventbridgeParameters({
  /// Free-form string used to decide what fields to expect in the event detail. Up to 128 characters.
  required final pulumi.Input<String> detailType,

  /// Source of the event.
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'detailType': detailType, 'source': source};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detailType: pulumi.decodeInput(map['detailType'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
    );
  }
}
