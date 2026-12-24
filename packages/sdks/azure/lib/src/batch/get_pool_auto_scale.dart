// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPoolAutoScale({
  /// The interval to wait before evaluating if the pool needs to be scaled.
  required final pulumi.Input<String> evaluationInterval,

  /// The autoscale formula that needs to be used for scaling the Batch pool.
  required final pulumi.Input<String> formula,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluationInterval': evaluationInterval,
      'formula': formula,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluationInterval: pulumi.decodeInput(
        map['evaluationInterval'],
        pulumi.decodeString,
      ),
      formula: pulumi.decodeInput(map['formula'], pulumi.decodeString),
    );
  }
}
