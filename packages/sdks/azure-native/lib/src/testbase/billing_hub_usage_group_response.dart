// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'billing_hub_execution_usage_detail_response.dart';

class const BillingHubUsageGroupResponse({
  final pulumi.Input<List<BillingHubExecutionUsageDetailResponse>?>?
  executionUsageDetails,
  final pulumi.Input<String?>? osBuild,
  final pulumi.Input<String?>? productFamily,
  final pulumi.Input<String?>? release,
  final pulumi.Input<String?>? releaseBuildDate,
  final pulumi.Input<double?>? releaseBuildNumber,
  final pulumi.Input<double?>? releaseBuildRevision,
  final pulumi.Input<String?>? testType,
  final pulumi.Input<double?>? totalCharges,
  final pulumi.Input<double?>? totalUsedBillableHours,
  final pulumi.Input<double?>? totalUsedFreeHours,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionUsageDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<BillingHubExecutionUsageDetailResponse>,
            List<Map<String, dynamic>>
          >(
            executionUsageDetails,
            (value) =>
                pulumi.Input.encodeList<
                  BillingHubExecutionUsageDetailResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'osBuild': ?osBuild,
      'productFamily': ?productFamily,
      'release': ?release,
      'releaseBuildDate': ?releaseBuildDate,
      'releaseBuildNumber': ?releaseBuildNumber,
      'releaseBuildRevision': ?releaseBuildRevision,
      'testType': ?testType,
      'totalCharges': ?totalCharges,
      'totalUsedBillableHours': ?totalUsedBillableHours,
      'totalUsedFreeHours': ?totalUsedFreeHours,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionUsageDetails: pulumi.decodeOptionalInput(
        map['executionUsageDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          BillingHubExecutionUsageDetailResponse.fromMap,
        ),
      ),
      osBuild: pulumi.decodeOptionalInput(map['osBuild'], pulumi.decodeString),
      productFamily: pulumi.decodeOptionalInput(
        map['productFamily'],
        pulumi.decodeString,
      ),
      release: pulumi.decodeOptionalInput(map['release'], pulumi.decodeString),
      releaseBuildDate: pulumi.decodeOptionalInput(
        map['releaseBuildDate'],
        pulumi.decodeString,
      ),
      releaseBuildNumber: pulumi.decodeOptionalInput(
        map['releaseBuildNumber'],
        pulumi.decodeNumber,
      ),
      releaseBuildRevision: pulumi.decodeOptionalInput(
        map['releaseBuildRevision'],
        pulumi.decodeNumber,
      ),
      testType: pulumi.decodeOptionalInput(
        map['testType'],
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
    );
  }
}
