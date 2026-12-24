// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BareMetalAdminClusterClusterOperations({
  /// Whether collection of application logs/metrics should be enabled (in addition to system logs/metrics).
  final pulumi.Input<bool?>? enableApplicationLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableApplicationLogs': ?enableApplicationLogs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableApplicationLogs: pulumi.decodeOptionalInput(
        map['enableApplicationLogs'],
        pulumi.decodeBool,
      ),
    );
  }
}
