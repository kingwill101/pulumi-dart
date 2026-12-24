// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_patch_baseline_approval_rule_patch_filter.dart';

class const GetPatchBaselineApprovalRule({
  /// Number of days after the release date of each patch matched by the rule the patch is marked as approved in the patch baseline.
  required final pulumi.Input<int> approveAfterDays,

  /// Cutoff date for auto approval of released patches. Any patches released on or before this date are installed automatically. Date is formatted as `YYYY-MM-DD`. Conflicts with `approveAfterDays`
  required final pulumi.Input<String> approveUntilDate,

  /// Compliance level for patches approved by this rule.
  required final pulumi.Input<String> complianceLevel,

  /// Boolean enabling the application of non-security updates.
  required final pulumi.Input<bool> enableNonSecurity,

  /// Patch filter group that defines the criteria for the rule.
  required final pulumi.Input<List<GetPatchBaselineApprovalRulePatchFilter>>
  patchFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approveAfterDays': approveAfterDays,
      'approveUntilDate': approveUntilDate,
      'complianceLevel': complianceLevel,
      'enableNonSecurity': enableNonSecurity,
      'patchFilters':
          pulumi.Input.mapInputValue<
            List<GetPatchBaselineApprovalRulePatchFilter>,
            List<Map<String, dynamic>>
          >(
            patchFilters,
            (value) =>
                pulumi.Input.encodeList<
                  GetPatchBaselineApprovalRulePatchFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approveAfterDays: pulumi.decodeInput(
        map['approveAfterDays'],
        pulumi.decodeInt,
      ),
      approveUntilDate: pulumi.decodeInput(
        map['approveUntilDate'],
        pulumi.decodeString,
      ),
      complianceLevel: pulumi.decodeInput(
        map['complianceLevel'],
        pulumi.decodeString,
      ),
      enableNonSecurity: pulumi.decodeInput(
        map['enableNonSecurity'],
        pulumi.decodeBool,
      ),
      patchFilters: pulumi.decodeInput(
        map['patchFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPatchBaselineApprovalRulePatchFilter.fromMap,
        ),
      ),
    );
  }
}
