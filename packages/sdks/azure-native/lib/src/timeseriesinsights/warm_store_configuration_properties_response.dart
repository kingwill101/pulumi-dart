// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The warm store configuration provides the details to create a warm store cache that will retain a copy of the environment's data available for faster query.
class const WarmStoreConfigurationPropertiesResponse({
  /// ISO8601 timespan specifying the number of days the environment's events will be available for query from the warm store.
  required final pulumi.Input<String> dataRetention,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataRetention': dataRetention};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataRetention: pulumi.decodeInput(
        map['dataRetention'],
        pulumi.decodeString,
      ),
    );
  }
}
