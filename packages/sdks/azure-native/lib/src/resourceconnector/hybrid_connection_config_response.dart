// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains the REP (rendezvous endpoint) and “Listener” access token from notification service (NS).
class const HybridConnectionConfigResponse({
  /// Timestamp when this token will be expired.
  required final pulumi.Input<double> expirationTime,

  /// Name of the connection
  required final pulumi.Input<String> hybridConnectionName,

  /// Name of the notification service.
  required final pulumi.Input<String> relay,

  /// Listener access token
  required final pulumi.Input<String> token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationTime': expirationTime,
      'hybridConnectionName': hybridConnectionName,
      'relay': relay,
      'token': token,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationTime: pulumi.decodeInput(
        map['expirationTime'],
        pulumi.decodeNumber,
      ),
      hybridConnectionName: pulumi.decodeInput(
        map['hybridConnectionName'],
        pulumi.decodeString,
      ),
      relay: pulumi.decodeInput(map['relay'], pulumi.decodeString),
      token: pulumi.decodeInput(map['token'], pulumi.decodeString),
    );
  }
}
