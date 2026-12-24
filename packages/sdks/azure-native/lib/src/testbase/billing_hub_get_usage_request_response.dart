// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BillingHubGetUsageRequestResponse({
  required final pulumi.Input<String> endTimeStamp,
  final pulumi.Input<int?>? pageIndex,
  final pulumi.Input<int?>? pageSize,
  required final pulumi.Input<String> startTimeStamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTimeStamp': endTimeStamp,
      'pageIndex': ?pageIndex,
      'pageSize': ?pageSize,
      'startTimeStamp': startTimeStamp,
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
      startTimeStamp: pulumi.decodeInput(
        map['startTimeStamp'],
        pulumi.decodeString,
      ),
    );
  }
}
