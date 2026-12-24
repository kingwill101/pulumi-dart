// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_budget_calculated_spend_actual_spend.dart';

class const GetBudgetCalculatedSpend({
  /// Amount of cost, usage, RI units, or Savings Plans units used. See `actualSpend` Block for details.
  required final pulumi.Input<List<GetBudgetCalculatedSpendActualSpend>>
  actualSpends,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actualSpends':
          pulumi.Input.mapInputValue<
            List<GetBudgetCalculatedSpendActualSpend>,
            List<Map<String, dynamic>>
          >(
            actualSpends,
            (value) =>
                pulumi.Input.encodeList<
                  GetBudgetCalculatedSpendActualSpend,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actualSpends: pulumi.decodeInput(
        map['actualSpends'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBudgetCalculatedSpendActualSpend.fromMap,
        ),
      ),
    );
  }
}
