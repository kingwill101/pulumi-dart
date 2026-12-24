// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataIntegrationScheduleConfig({
  /// Start date for objects to import in the first flow run as an Unix/epoch timestamp in milliseconds or in ISO-8601 format. This needs to be a time in the past, meaning that the data created or updated before this given date will not be downloaded.
  required final pulumi.Input<String> firstExecutionFrom,

  /// Name of the object to pull from the data source. Examples of objects in Salesforce include `Case`, `Account`, or `Lead`.
  required final pulumi.Input<String> object_,

  /// How often the data should be pulled from data source. Examples include `rate(1 hour)`, `rate(3 hours)`, `rate(1 day)`.
  required final pulumi.Input<String> scheduleExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firstExecutionFrom': firstExecutionFrom,
      'object': object_,
      'scheduleExpression': scheduleExpression,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firstExecutionFrom: pulumi.decodeInput(
        map['firstExecutionFrom'],
        pulumi.decodeString,
      ),
      object_: pulumi.decodeInput(map['object'], pulumi.decodeString),
      scheduleExpression: pulumi.decodeInput(
        map['scheduleExpression'],
        pulumi.decodeString,
      ),
    );
  }
}
