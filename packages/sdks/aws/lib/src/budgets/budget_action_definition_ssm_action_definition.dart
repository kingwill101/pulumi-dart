// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BudgetActionDefinitionSsmActionDefinition({
  /// Action subType. Valid values are `STOP_EC2_INSTANCES` or `STOP_RDS_INSTANCES`.
  required final pulumi.Input<String> actionSubType,

  /// EC2 and RDS instance IDs.
  required final pulumi.Input<List<String>> instanceIds,

  /// Region to run the SSM document.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionSubType': actionSubType,
      'instanceIds': instanceIds,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionSubType: pulumi.decodeInput(
        map['actionSubType'],
        pulumi.decodeString,
      ),
      instanceIds: pulumi.decodeInput(
        map['instanceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
