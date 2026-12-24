// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBudgetPlannedLimit({
  /// Amount of cost or usage measured for the budget.
  required final pulumi.Input<String> amount,

  /// Start time of the budget limit. Format: `2017-01-01_12:00`.
  required final pulumi.Input<String> startTime,

  /// Unit of measurement used for the budget, such as dollars or GB.
  required final pulumi.Input<String> unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amount': amount,
      'startTime': startTime,
      'unit': unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeInput(map['amount'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
    );
  }
}
