// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'response_policy_rule_local_data_local_data.dart';

class const ResponsePolicyRuleLocalData({
  /// All resource record sets for this selector, one per resource record type. The name must match the dns_name.
  /// Structure is documented below.
  required final pulumi.Input<List<ResponsePolicyRuleLocalDataLocalData>>
  localDatas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localDatas':
          pulumi.Input.mapInputValue<
            List<ResponsePolicyRuleLocalDataLocalData>,
            List<Map<String, dynamic>>
          >(
            localDatas,
            (value) =>
                pulumi.Input.encodeList<
                  ResponsePolicyRuleLocalDataLocalData,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localDatas: pulumi.decodeInput(
        map['localDatas'],
        (value) => pulumi.decodeObjectList(
          value,
          ResponsePolicyRuleLocalDataLocalData.fromMap,
        ),
      ),
    );
  }
}
