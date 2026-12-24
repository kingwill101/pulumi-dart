// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesServicebus({
  /// When enabled, the $Default rule is automatically deleted after creating a Service Bus subscription, preventing unfiltered message delivery.
  final pulumi.Input<bool?>? autoDeleteSubscriptionDefaultRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeleteSubscriptionDefaultRule': ?autoDeleteSubscriptionDefaultRule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDeleteSubscriptionDefaultRule: pulumi.decodeOptionalInput(
        map['autoDeleteSubscriptionDefaultRule'],
        pulumi.decodeBool,
      ),
    );
  }
}
