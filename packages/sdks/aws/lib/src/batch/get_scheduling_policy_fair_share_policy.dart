// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_scheduling_policy_fair_share_policy_share_distribution.dart';

class const GetSchedulingPolicyFairSharePolicy({
  /// Value used to reserve some of the available maximum vCPU for fair share identifiers that have not yet been used. For more information, see [FairsharePolicy](https://docs.aws.amazon.com/batch/latest/APIReference/API_FairsharePolicy.html).
  required final pulumi.Input<int> computeReservation,

  /// Time period to use to calculate a fair share percentage for each fair share identifier in use, in seconds. For more information, see [FairsharePolicy](https://docs.aws.amazon.com/batch/latest/APIReference/API_FairsharePolicy.html).
  required final pulumi.Input<int> shareDecaySeconds,

  /// One or more share distribution blocks which define the weights for the fair share identifiers for the fair share policy. For more information, see [FairsharePolicy](https://docs.aws.amazon.com/batch/latest/APIReference/API_FairsharePolicy.html). The `shareDistribution` block is documented below.
  required final pulumi.Input<
    List<GetSchedulingPolicyFairSharePolicyShareDistribution>
  >
  shareDistributions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeReservation': computeReservation,
      'shareDecaySeconds': shareDecaySeconds,
      'shareDistributions':
          pulumi.Input.mapInputValue<
            List<GetSchedulingPolicyFairSharePolicyShareDistribution>,
            List<Map<String, dynamic>>
          >(
            shareDistributions,
            (value) =>
                pulumi.Input.encodeList<
                  GetSchedulingPolicyFairSharePolicyShareDistribution,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeReservation: pulumi.decodeInput(
        map['computeReservation'],
        pulumi.decodeInt,
      ),
      shareDecaySeconds: pulumi.decodeInput(
        map['shareDecaySeconds'],
        pulumi.decodeInt,
      ),
      shareDistributions: pulumi.decodeInput(
        map['shareDistributions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSchedulingPolicyFairSharePolicyShareDistribution.fromMap,
        ),
      ),
    );
  }
}
