// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEventIntegrationEventFilter({
  /// Source of the events.
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'source': source};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(source: pulumi.decodeInput(map['source'], pulumi.decodeString));
  }
}
