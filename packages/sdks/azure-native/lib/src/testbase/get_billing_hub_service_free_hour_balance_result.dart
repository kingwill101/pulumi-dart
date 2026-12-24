// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'billing_hub_free_hour_increment_entry_response.dart';

/// Result data returned by getBillingHubServiceFreeHourBalance.
class const GetBillingHubServiceFreeHourBalanceResult({
  final List<BillingHubFreeHourIncrementEntryResponse>? incrementEntries,
  final double? totalRemainingFreeHours,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'incrementEntries': ?switch (incrementEntries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            BillingHubFreeHourIncrementEntryResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'totalRemainingFreeHours': ?totalRemainingFreeHours,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      incrementEntries: pulumi.decodeOptional(
        map['incrementEntries'],
        (value) => pulumi.decodeObjectList(
          value,
          BillingHubFreeHourIncrementEntryResponse.fromMap,
        ),
      ),
      totalRemainingFreeHours: pulumi.decodeOptional(
        map['totalRemainingFreeHours'],
        pulumi.decodeNumber,
      ),
    );
  }
}
