// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SubscriptionClientScopedSubscription({
  /// Specifies the Client ID of the application that created the client-scoped subscription. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Client ID can be null or empty, but it must match the client ID set on the JMS client application. From the Azure Service Bus perspective, a null client ID and an empty client id have the same behavior. If the client ID is set to null or empty, it is only accessible to client applications whose client ID is also set to null or empty.
  final pulumi.Input<String?>? clientId,

  /// Whether the client scoped subscription is durable. This property can only be controlled from the application side.
  final pulumi.Input<bool?>? isClientScopedSubscriptionDurable,

  /// Whether the client scoped subscription is shareable. Defaults to `true` Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? isClientScopedSubscriptionShareable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'isClientScopedSubscriptionDurable': ?isClientScopedSubscriptionDurable,
      'isClientScopedSubscriptionShareable':
          ?isClientScopedSubscriptionShareable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      isClientScopedSubscriptionDurable: pulumi.decodeOptionalInput(
        map['isClientScopedSubscriptionDurable'],
        pulumi.decodeBool,
      ),
      isClientScopedSubscriptionShareable: pulumi.decodeOptionalInput(
        map['isClientScopedSubscriptionShareable'],
        pulumi.decodeBool,
      ),
    );
  }
}
