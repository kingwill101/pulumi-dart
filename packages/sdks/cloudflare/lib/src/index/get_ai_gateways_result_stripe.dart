// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_gateways_result_stripe_usage_event.dart';

class const GetAiGatewaysResultStripe({
  required final pulumi.Input<String> authorization,
  required final pulumi.Input<List<GetAiGatewaysResultStripeUsageEvent>>
  usageEvents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorization': authorization,
      'usageEvents':
          pulumi.Input.mapInputValue<
            List<GetAiGatewaysResultStripeUsageEvent>,
            List<Map<String, dynamic>>
          >(
            usageEvents,
            (value) =>
                pulumi.Input.encodeList<
                  GetAiGatewaysResultStripeUsageEvent,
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
          GetAiGatewaysResultStripeUsageEvent.fromMap,
        ),
      ),
    );
  }
}
