// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of subscription Response for Changed Target Directory.
class const TargetDirectoryResultPropertiesResponse({
  /// Destination Owner Id where Subscription will be accepted.
  required final pulumi.Input<String> destinationOwnerId,

  /// Destination Tenant Id where Subscription will be accepted.
  required final pulumi.Input<String> destinationTenantId,

  /// Subscription Initiate Request Expiry time
  required final pulumi.Input<String> expiresOn,

  /// Subscription Status.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationOwnerId': destinationOwnerId,
      'destinationTenantId': destinationTenantId,
      'expiresOn': expiresOn,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationOwnerId: pulumi.decodeInput(
        map['destinationOwnerId'],
        pulumi.decodeString,
      ),
      destinationTenantId: pulumi.decodeInput(
        map['destinationTenantId'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeInput(map['expiresOn'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
