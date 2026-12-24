// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEventsEvent({
  /// Date and time of the event, in RFC3339 format.
  required final pulumi.Input<String> date,

  /// Set of event categories to filter on, e.g. `failure`, `maintenance`, `configuration change`. Defaults to all categories.
  required final pulumi.Input<List<String>> eventCategories,

  /// Text of the event.
  required final pulumi.Input<String> message,

  /// ARN of the event source.
  required final pulumi.Input<String> sourceArn,

  /// Identifier of the source, such as a DB instance or DB cluster identifier. Requires `sourceType` to also be set.
  required final pulumi.Input<String> sourceIdentifier,

  /// Type of source. Valid values include `db-instance`, `db-cluster`, `db-snapshot`, `db-parameter-group`, `db-security-group`, `db-cluster-snapshot`, `custom-engine-version`, `db-proxy`, `blue-green-deployment`, `db-shard-group`, and `zero-etl`.
  required final pulumi.Input<String> sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'date': date,
      'eventCategories': eventCategories,
      'message': message,
      'sourceArn': sourceArn,
      'sourceIdentifier': sourceIdentifier,
      'sourceType': sourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      date: pulumi.decodeInput(map['date'], pulumi.decodeString),
      eventCategories: pulumi.decodeInput(
        map['eventCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      sourceArn: pulumi.decodeInput(map['sourceArn'], pulumi.decodeString),
      sourceIdentifier: pulumi.decodeInput(
        map['sourceIdentifier'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
    );
  }
}
