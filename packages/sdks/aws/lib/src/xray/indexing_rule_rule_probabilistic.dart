// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IndexingRuleRuleProbabilistic({
  final pulumi.Input<double?>? actualSamplingPercentage,

  /// Configured sampling percentage of traceIds.
  required final pulumi.Input<double> desiredSamplingPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actualSamplingPercentage': ?actualSamplingPercentage,
      'desiredSamplingPercentage': desiredSamplingPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actualSamplingPercentage: pulumi.decodeOptionalInput(
        map['actualSamplingPercentage'],
        pulumi.decodeNumber,
      ),
      desiredSamplingPercentage: pulumi.decodeInput(
        map['desiredSamplingPercentage'],
        pulumi.decodeNumber,
      ),
    );
  }
}
