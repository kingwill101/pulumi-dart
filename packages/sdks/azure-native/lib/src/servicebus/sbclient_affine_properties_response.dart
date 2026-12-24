// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties specific to client affine subscriptions.
class const SBClientAffinePropertiesResponse({
  /// Indicates the Client ID of the application that created the client-affine subscription.
  final pulumi.Input<String?>? clientId,

  /// For client-affine subscriptions, this value indicates whether the subscription is durable or not.
  final pulumi.Input<bool?>? isDurable,

  /// For client-affine subscriptions, this value indicates whether the subscription is shared or not.
  final pulumi.Input<bool?>? isShared,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'isDurable': ?isDurable,
      'isShared': ?isShared,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      isDurable: pulumi.decodeOptionalInput(
        map['isDurable'],
        pulumi.decodeBool,
      ),
      isShared: pulumi.decodeOptionalInput(map['isShared'], pulumi.decodeBool),
    );
  }
}
