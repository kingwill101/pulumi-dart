// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of subscription Request for Changed Target Directory.
class const TargetDirectoryRequestProperties({
  /// The destination OwnerId, can be object id or email address
  final pulumi.Input<String?>? destinationOwnerId,

  /// The destination Tenant id where subscription needs to be accepted
  final pulumi.Input<String?>? destinationTenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationOwnerId': ?destinationOwnerId,
      'destinationTenantId': ?destinationTenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationOwnerId: pulumi.decodeOptionalInput(
        map['destinationOwnerId'],
        pulumi.decodeString,
      ),
      destinationTenantId: pulumi.decodeOptionalInput(
        map['destinationTenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
