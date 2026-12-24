// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Set workload type to optimize storage for SQL Server.
class const SqlWorkloadTypeUpdateSettingsResponse({
  /// SQL Server workload type.
  final pulumi.Input<String?>? sqlWorkloadType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sqlWorkloadType': ?sqlWorkloadType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sqlWorkloadType: pulumi.decodeOptionalInput(
        map['sqlWorkloadType'],
        pulumi.decodeString,
      ),
    );
  }
}
