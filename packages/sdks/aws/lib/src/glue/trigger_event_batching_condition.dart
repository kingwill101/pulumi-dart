// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TriggerEventBatchingCondition({
  /// Number of events that must be received from Amazon EventBridge before EventBridge event trigger fires.
  required final pulumi.Input<int> batchSize,

  /// Window of time in seconds after which EventBridge event trigger fires. Window starts when first event is received. Default value is `900`.
  final pulumi.Input<int?>? batchWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchSize': batchSize,
      'batchWindow': ?batchWindow,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchSize: pulumi.decodeInput(map['batchSize'], pulumi.decodeInt),
      batchWindow: pulumi.decodeOptionalInput(
        map['batchWindow'],
        pulumi.decodeInt,
      ),
    );
  }
}
