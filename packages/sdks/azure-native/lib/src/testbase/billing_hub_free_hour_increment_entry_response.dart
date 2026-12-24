// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BillingHubFreeHourIncrementEntryResponse({
  final pulumi.Input<String?>? createTimeStamp,
  final pulumi.Input<String?>? expirationTimeStamp,
  final pulumi.Input<String?>? freeHourStatus,
  final pulumi.Input<String?>? freeHourType,
  final pulumi.Input<double?>? incrementalFreeHours,
  final pulumi.Input<double?>? remainingFreeHours,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTimeStamp': ?createTimeStamp,
      'expirationTimeStamp': ?expirationTimeStamp,
      'freeHourStatus': ?freeHourStatus,
      'freeHourType': ?freeHourType,
      'incrementalFreeHours': ?incrementalFreeHours,
      'remainingFreeHours': ?remainingFreeHours,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTimeStamp: pulumi.decodeOptionalInput(
        map['createTimeStamp'],
        pulumi.decodeString,
      ),
      expirationTimeStamp: pulumi.decodeOptionalInput(
        map['expirationTimeStamp'],
        pulumi.decodeString,
      ),
      freeHourStatus: pulumi.decodeOptionalInput(
        map['freeHourStatus'],
        pulumi.decodeString,
      ),
      freeHourType: pulumi.decodeOptionalInput(
        map['freeHourType'],
        pulumi.decodeString,
      ),
      incrementalFreeHours: pulumi.decodeOptionalInput(
        map['incrementalFreeHours'],
        pulumi.decodeNumber,
      ),
      remainingFreeHours: pulumi.decodeOptionalInput(
        map['remainingFreeHours'],
        pulumi.decodeNumber,
      ),
    );
  }
}
