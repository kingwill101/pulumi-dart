// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details about the SaaS offer purchased from the marketplace.
class const SaasPropertiesResponse({
  /// Resource ID of the SaaS offer purchased from the marketplace.
  final pulumi.Input<String?>? saasResourceId,

  /// Subscription ID of the SaaS offer purchased from the marketplace.
  final pulumi.Input<String?>? saasSubscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'saasResourceId': ?saasResourceId,
      'saasSubscriptionId': ?saasSubscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      saasResourceId: pulumi.decodeOptionalInput(
        map['saasResourceId'],
        pulumi.decodeString,
      ),
      saasSubscriptionId: pulumi.decodeOptionalInput(
        map['saasSubscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
