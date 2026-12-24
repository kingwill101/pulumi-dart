// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFlowStreamConnectionString.
class const GetFlowStreamConnectionStringResult({
  /// The connection string for the specified streaming flow
  final String? connectionString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'connectionString': ?connectionString};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeOptional(
        map['connectionString'],
        pulumi.decodeString,
      ),
    );
  }
}
