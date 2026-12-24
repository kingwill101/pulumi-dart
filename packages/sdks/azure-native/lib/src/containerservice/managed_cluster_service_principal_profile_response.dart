// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about a service principal identity for the cluster to use for manipulating Azure APIs.
class const ManagedClusterServicePrincipalProfileResponse({
  /// The ID for the service principal.
  required final pulumi.Input<String> clientId,

  /// The secret password associated with the service principal in plain text.
  final pulumi.Input<String?>? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clientId': clientId, 'secret': ?secret};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
    );
  }
}
