// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ControlFilterAction({
  /// The data store to filter.
  required final pulumi.Input<String> dataStore,

  /// The filter to apply to the search results.
  required final pulumi.Input<String> filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataStore': dataStore, 'filter': filter};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStore: pulumi.decodeInput(map['dataStore'], pulumi.decodeString),
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
    );
  }
}
