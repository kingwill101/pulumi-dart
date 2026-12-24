// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VaultCritical Operation protected by a resource guard
class const ResourceGuardOperationDetailResponse({
  final pulumi.Input<String?>? defaultResourceRequest,
  final pulumi.Input<String?>? vaultCriticalOperation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultResourceRequest': ?defaultResourceRequest,
      'vaultCriticalOperation': ?vaultCriticalOperation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultResourceRequest: pulumi.decodeOptionalInput(
        map['defaultResourceRequest'],
        pulumi.decodeString,
      ),
      vaultCriticalOperation: pulumi.decodeOptionalInput(
        map['vaultCriticalOperation'],
        pulumi.decodeString,
      ),
    );
  }
}
