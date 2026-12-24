// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_policy_rule.dart';

/// Input properties used for looking up and filtering ManagementPolicy resources.
class const ManagementPolicyState({
  /// A `rule` block as documented below.
  final pulumi.Input<List<ManagementPolicyRule>?>? rules,

  /// Specifies the id of the storage account to apply the management policy to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagementPolicyRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  ManagementPolicyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageAccountId': ?storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, ManagementPolicyRule.fromMap),
      ),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
