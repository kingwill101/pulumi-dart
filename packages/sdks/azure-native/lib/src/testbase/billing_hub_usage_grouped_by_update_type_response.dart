// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'billing_hub_usage_group_response.dart';

class const BillingHubUsageGroupedByUpdateTypeResponse({
  final pulumi.Input<double?>? totalCharges,
  final pulumi.Input<double?>? totalUsedBillableHours,
  final pulumi.Input<double?>? totalUsedFreeHours,
  final pulumi.Input<String?>? updateType,
  final pulumi.Input<List<BillingHubUsageGroupResponse>?>? usageGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'totalCharges': ?totalCharges,
      'totalUsedBillableHours': ?totalUsedBillableHours,
      'totalUsedFreeHours': ?totalUsedFreeHours,
      'updateType': ?updateType,
      'usageGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<BillingHubUsageGroupResponse>,
            List<Map<String, dynamic>>
          >(
            usageGroups,
            (value) =>
                pulumi.Input.encodeList<
                  BillingHubUsageGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      totalCharges: pulumi.decodeOptionalInput(
        map['totalCharges'],
        pulumi.decodeNumber,
      ),
      totalUsedBillableHours: pulumi.decodeOptionalInput(
        map['totalUsedBillableHours'],
        pulumi.decodeNumber,
      ),
      totalUsedFreeHours: pulumi.decodeOptionalInput(
        map['totalUsedFreeHours'],
        pulumi.decodeNumber,
      ),
      updateType: pulumi.decodeOptionalInput(
        map['updateType'],
        pulumi.decodeString,
      ),
      usageGroups: pulumi.decodeOptionalInput(
        map['usageGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          BillingHubUsageGroupResponse.fromMap,
        ),
      ),
    );
  }
}
