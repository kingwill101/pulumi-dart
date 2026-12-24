// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'labeling_job_human_task_config_public_workforce_task_price_amount_in_usd.dart';

class const LabelingJobHumanTaskConfigPublicWorkforceTaskPrice({
  /// Amount of money paid to an Amazon Mechanical Turk worker in United States dollars. Fields are documented below.
  final pulumi.Input<
    LabelingJobHumanTaskConfigPublicWorkforceTaskPriceAmountInUsd?
  >?
  amountInUsd,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amountInUsd':
          ?pulumi.Input.mapOptionalInputValue<
            LabelingJobHumanTaskConfigPublicWorkforceTaskPriceAmountInUsd,
            Map<String, dynamic>
          >(amountInUsd, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amountInUsd: pulumi.decodeOptionalObjectInput(
        map['amountInUsd'],
        LabelingJobHumanTaskConfigPublicWorkforceTaskPriceAmountInUsd.fromMap,
      ),
    );
  }
}
