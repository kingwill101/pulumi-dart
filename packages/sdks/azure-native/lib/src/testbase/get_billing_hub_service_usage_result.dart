// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'billing_hub_get_usage_request_response.dart';
import 'billing_hub_package_usage_response.dart';

/// Result data returned by getBillingHubServiceUsage.
class const GetBillingHubServiceUsageResult({
  final BillingHubGetUsageRequestResponse? nextRequest,
  final List<BillingHubPackageUsageResponse>? packageUsageEntries,
  final double? totalCharges,
  final double? totalUsedBillableHours,
  final double? totalUsedFreeHours,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextRequest': ?nextRequest?.toMap(),
      'packageUsageEntries': ?switch (packageUsageEntries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            BillingHubPackageUsageResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'totalCharges': ?totalCharges,
      'totalUsedBillableHours': ?totalUsedBillableHours,
      'totalUsedFreeHours': ?totalUsedFreeHours,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextRequest: pulumi.decodeNullableObject(
        map['nextRequest'],
        BillingHubGetUsageRequestResponse.fromMap,
      ),
      packageUsageEntries: pulumi.decodeOptional(
        map['packageUsageEntries'],
        (value) => pulumi.decodeObjectList(
          value,
          BillingHubPackageUsageResponse.fromMap,
        ),
      ),
      totalCharges: pulumi.decodeOptional(
        map['totalCharges'],
        pulumi.decodeNumber,
      ),
      totalUsedBillableHours: pulumi.decodeOptional(
        map['totalUsedBillableHours'],
        pulumi.decodeNumber,
      ),
      totalUsedFreeHours: pulumi.decodeOptional(
        map['totalUsedFreeHours'],
        pulumi.decodeNumber,
      ),
    );
  }
}
