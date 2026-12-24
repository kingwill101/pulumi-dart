// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The data type which is created by the connector,
/// including a query indicated when was the last time that data type was received in the workspace.
class const ConnectorDataTypeResponse({
  /// Gets or sets the query to indicate when relevant data was last received in the workspace.
  required final pulumi.Input<String> lastDataReceivedQuery,

  /// Gets or sets the name of the data type to show in the graph.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastDataReceivedQuery': lastDataReceivedQuery,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastDataReceivedQuery: pulumi.decodeInput(
        map['lastDataReceivedQuery'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
