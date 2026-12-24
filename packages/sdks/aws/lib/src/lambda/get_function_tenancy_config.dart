// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFunctionTenancyConfig({
  /// Tenant Isolation Mode. Valid values: `PER_TENANT`.
  required final pulumi.Input<String> tenantIsolationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tenantIsolationMode': tenantIsolationMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tenantIsolationMode: pulumi.decodeInput(
        map['tenantIsolationMode'],
        pulumi.decodeString,
      ),
    );
  }
}
