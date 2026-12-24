// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_definition_human_loop_config_public_workforce_task_price_amount_in_usd.dart';

class const FlowDefinitionHumanLoopConfigPublicWorkforceTaskPrice({
  /// Defines the amount of money paid to an Amazon Mechanical Turk worker in United States dollars. See Amount In Usd details below.
  final pulumi.Input<
    FlowDefinitionHumanLoopConfigPublicWorkforceTaskPriceAmountInUsd?
  >?
  amountInUsd,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amountInUsd':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDefinitionHumanLoopConfigPublicWorkforceTaskPriceAmountInUsd,
            Map<String, dynamic>
          >(amountInUsd, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amountInUsd: pulumi.decodeOptionalObjectInput(
        map['amountInUsd'],
        FlowDefinitionHumanLoopConfigPublicWorkforceTaskPriceAmountInUsd
            .fromMap,
      ),
    );
  }
}
