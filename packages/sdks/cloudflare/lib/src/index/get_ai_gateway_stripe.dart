// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_gateway_stripe_usage_event.dart';

class const GetAiGatewayStripe({
  required final pulumi.Input<String> authorization,
  required final pulumi.Input<List<GetAiGatewayStripeUsageEvent>> usageEvents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorization': authorization,
      'usageEvents':
          pulumi.Input.mapInputValue<
            List<GetAiGatewayStripeUsageEvent>,
            List<Map<String, dynamic>>
          >(
            usageEvents,
            (value) =>
                pulumi.Input.encodeList<
                  GetAiGatewayStripeUsageEvent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorization: pulumi.decodeInput(
        map['authorization'],
        pulumi.decodeString,
      ),
      usageEvents: pulumi.decodeInput(
        map['usageEvents'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAiGatewayStripeUsageEvent.fromMap,
        ),
      ),
    );
  }
}
