// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This class contains all the details about a critical operation.
class const ResourceGuardOperationResponse({
  /// Type of resource request.
  required final pulumi.Input<String> requestResourceType,

  /// Name of the critical operation.
  required final pulumi.Input<String> vaultCriticalOperation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestResourceType': requestResourceType,
      'vaultCriticalOperation': vaultCriticalOperation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestResourceType: pulumi.decodeInput(
        map['requestResourceType'],
        pulumi.decodeString,
      ),
      vaultCriticalOperation: pulumi.decodeInput(
        map['vaultCriticalOperation'],
        pulumi.decodeString,
      ),
    );
  }
}
