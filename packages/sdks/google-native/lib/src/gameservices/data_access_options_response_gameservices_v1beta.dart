// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Write a Data Access (Gin) log
class const DataAccessOptionsResponseGameservicesV1beta({
  required final pulumi.Input<String> logMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logMode': logMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logMode: pulumi.decodeInput(map['logMode'], pulumi.decodeString),
    );
  }
}
