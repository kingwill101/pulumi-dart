// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_computelimit_get_guest_subscription_args_doc}
/// Arguments for getGuestSubscription.
/// {@endtemplate}
/// {@macro pulumi_computelimit_get_guest_subscription_args_doc}
class const GetGuestSubscriptionArgs({
  /// The name of the GuestSubscription
  required final pulumi.Input<String> guestSubscriptionId,

  /// The name of the Azure region.
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'guestSubscriptionId': guestSubscriptionId,
      'location': location,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      guestSubscriptionId: pulumi.decodeInput(
        map['guestSubscriptionId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
