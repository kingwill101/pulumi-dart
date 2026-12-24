// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSchedulingPolicyFairSharePolicyShareDistribution({
  /// Fair share identifier or fair share identifier prefix. For more information, see [ShareAttributes](https://docs.aws.amazon.com/batch/latest/APIReference/API_ShareAttributes.html).
  required final pulumi.Input<String> shareIdentifier,

  /// Weight factor for the fair share identifier. For more information, see [ShareAttributes](https://docs.aws.amazon.com/batch/latest/APIReference/API_ShareAttributes.html).
  required final pulumi.Input<double> weightFactor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'shareIdentifier': shareIdentifier,
      'weightFactor': weightFactor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      shareIdentifier: pulumi.decodeInput(
        map['shareIdentifier'],
        pulumi.decodeString,
      ),
      weightFactor: pulumi.decodeInput(
        map['weightFactor'],
        pulumi.decodeNumber,
      ),
    );
  }
}
