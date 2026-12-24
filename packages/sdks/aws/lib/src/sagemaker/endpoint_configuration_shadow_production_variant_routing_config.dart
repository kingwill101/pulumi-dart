// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointConfigurationShadowProductionVariantRoutingConfig({
  /// How the endpoint routes incoming traffic. Valid values are `LEAST_OUTSTANDING_REQUESTS` and `RANDOM`. `LEAST_OUTSTANDING_REQUESTS` routes requests to the specific instances that have more capacity to process them. `RANDOM` routes each request to a randomly chosen instance.
  required final pulumi.Input<String> routingStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'routingStrategy': routingStrategy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      routingStrategy: pulumi.decodeInput(
        map['routingStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
