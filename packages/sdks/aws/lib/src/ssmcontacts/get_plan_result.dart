// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_plan_stage.dart';

/// Result data returned by getPlan.
class const GetPlanResult({
  final String? contactId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// List of stages. A contact has an engagement plan with stages that contact specified contact channels. An escalation plan uses stages that contact specified contacts.
  final List<GetPlanStage>? stages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactId': ?contactId,
      'id': ?id,
      'region': ?region,
      'stages': ?switch (stages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPlanStage, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactId: pulumi.decodeOptional(map['contactId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      stages: pulumi.decodeOptional(
        map['stages'],
        (value) => pulumi.decodeObjectList(value, GetPlanStage.fromMap),
      ),
    );
  }
}
