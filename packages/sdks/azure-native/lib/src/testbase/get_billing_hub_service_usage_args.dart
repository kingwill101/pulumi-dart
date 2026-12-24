// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_testbase_get_billing_hub_service_usage_args_doc}
/// Arguments for getBillingHubServiceUsage.
/// {@endtemplate}
/// {@macro pulumi_testbase_get_billing_hub_service_usage_args_doc}
class const GetBillingHubServiceUsageArgs({
  required final pulumi.Input<String> endTimeStamp,
  final pulumi.Input<int?>? pageIndex,
  final pulumi.Input<int?>? pageSize,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
  required final pulumi.Input<String> startTimeStamp,

  /// The resource name of the Test Base Account.
  required final pulumi.Input<String> testBaseAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTimeStamp': endTimeStamp,
      'pageIndex': ?pageIndex,
      'pageSize': ?pageSize,
      'resourceGroupName': resourceGroupName,
      'startTimeStamp': startTimeStamp,
      'testBaseAccountName': testBaseAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTimeStamp: pulumi.decodeInput(
        map['endTimeStamp'],
        pulumi.decodeString,
      ),
      pageIndex: pulumi.decodeOptionalInput(map['pageIndex'], pulumi.decodeInt),
      pageSize: pulumi.decodeOptionalInput(map['pageSize'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      startTimeStamp: pulumi.decodeInput(
        map['startTimeStamp'],
        pulumi.decodeString,
      ),
      testBaseAccountName: pulumi.decodeInput(
        map['testBaseAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
