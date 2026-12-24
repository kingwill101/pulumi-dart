// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BillingHubExecutionUsageDetailResponse({
  final pulumi.Input<String?>? applicationName,
  final pulumi.Input<String?>? applicationVersion,
  final pulumi.Input<double?>? billedCharges,
  final pulumi.Input<String?>? endTimeStamp,
  final pulumi.Input<String?>? executionRequestId,
  final pulumi.Input<String?>? meterId,
  final pulumi.Input<String?>? osBuild,
  final pulumi.Input<String?>? release,
  final pulumi.Input<String?>? sku,
  final pulumi.Input<String?>? startTimeStamp,
  final pulumi.Input<String?>? testType,
  final pulumi.Input<String?>? updateType,
  final pulumi.Input<double?>? usedBillableHours,
  final pulumi.Input<double?>? usedFreeHours,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': ?applicationName,
      'applicationVersion': ?applicationVersion,
      'billedCharges': ?billedCharges,
      'endTimeStamp': ?endTimeStamp,
      'executionRequestId': ?executionRequestId,
      'meterId': ?meterId,
      'osBuild': ?osBuild,
      'release': ?release,
      'sku': ?sku,
      'startTimeStamp': ?startTimeStamp,
      'testType': ?testType,
      'updateType': ?updateType,
      'usedBillableHours': ?usedBillableHours,
      'usedFreeHours': ?usedFreeHours,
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
      billedCharges: pulumi.decodeOptionalInput(
        map['billedCharges'],
        pulumi.decodeNumber,
      ),
      endTimeStamp: pulumi.decodeOptionalInput(
        map['endTimeStamp'],
        pulumi.decodeString,
      ),
      executionRequestId: pulumi.decodeOptionalInput(
        map['executionRequestId'],
        pulumi.decodeString,
      ),
      meterId: pulumi.decodeOptionalInput(map['meterId'], pulumi.decodeString),
      osBuild: pulumi.decodeOptionalInput(map['osBuild'], pulumi.decodeString),
      release: pulumi.decodeOptionalInput(map['release'], pulumi.decodeString),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      startTimeStamp: pulumi.decodeOptionalInput(
        map['startTimeStamp'],
        pulumi.decodeString,
      ),
      testType: pulumi.decodeOptionalInput(
        map['testType'],
        pulumi.decodeString,
      ),
      updateType: pulumi.decodeOptionalInput(
        map['updateType'],
        pulumi.decodeString,
      ),
      usedBillableHours: pulumi.decodeOptionalInput(
        map['usedBillableHours'],
        pulumi.decodeNumber,
      ),
      usedFreeHours: pulumi.decodeOptionalInput(
        map['usedFreeHours'],
        pulumi.decodeNumber,
      ),
    );
  }
}
