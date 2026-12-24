// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SystemTopicEventSubscriptionAzureFunctionEndpoint({
  /// Specifies the ID of the Function where the Event Subscription will receive events. This must be the functions ID in format {function_app.id}/functions/{name}.
  required final pulumi.Input<String> functionId,

  /// Maximum number of events per batch.
  final pulumi.Input<int?>? maxEventsPerBatch,

  /// Preferred batch size in Kilobytes.
  final pulumi.Input<int?>? preferredBatchSizeInKilobytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionId': functionId,
      'maxEventsPerBatch': ?maxEventsPerBatch,
      'preferredBatchSizeInKilobytes': ?preferredBatchSizeInKilobytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionId: pulumi.decodeInput(map['functionId'], pulumi.decodeString),
      maxEventsPerBatch: pulumi.decodeOptionalInput(
        map['maxEventsPerBatch'],
        pulumi.decodeInt,
      ),
      preferredBatchSizeInKilobytes: pulumi.decodeOptionalInput(
        map['preferredBatchSizeInKilobytes'],
        pulumi.decodeInt,
      ),
    );
  }
}
