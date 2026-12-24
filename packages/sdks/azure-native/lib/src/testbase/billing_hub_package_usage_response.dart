// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'billing_hub_usage_grouped_by_update_type_response.dart';

class const BillingHubPackageUsageResponse({
  final pulumi.Input<String?>? applicationName,
  final pulumi.Input<String?>? applicationVersion,
  final pulumi.Input<String?>? azureResourceUri,
  final pulumi.Input<double?>? totalCharges,
  final pulumi.Input<double?>? totalUsedBillableHours,
  final pulumi.Input<double?>? totalUsedFreeHours,
  final pulumi.Input<List<BillingHubUsageGroupedByUpdateTypeResponse>?>?
  usageEntriesGroupedByUpdateType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': ?applicationName,
      'applicationVersion': ?applicationVersion,
      'azureResourceUri': ?azureResourceUri,
      'totalCharges': ?totalCharges,
      'totalUsedBillableHours': ?totalUsedBillableHours,
      'totalUsedFreeHours': ?totalUsedFreeHours,
      'usageEntriesGroupedByUpdateType':
          ?pulumi.Input.mapOptionalInputValue<
            List<BillingHubUsageGroupedByUpdateTypeResponse>,
            List<Map<String, dynamic>>
          >(
            usageEntriesGroupedByUpdateType,
            (value) =>
                pulumi.Input.encodeList<
                  BillingHubUsageGroupedByUpdateTypeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeOptionalInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      applicationVersion: pulumi.decodeOptionalInput(
        map['applicationVersion'],
        pulumi.decodeString,
      ),
      azureResourceUri: pulumi.decodeOptionalInput(
        map['azureResourceUri'],
        pulumi.decodeString,
      ),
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
      usageEntriesGroupedByUpdateType: pulumi.decodeOptionalInput(
        map['usageEntriesGroupedByUpdateType'],
        (value) => pulumi.decodeObjectList(
          value,
          BillingHubUsageGroupedByUpdateTypeResponse.fromMap,
        ),
      ),
    );
  }
}
