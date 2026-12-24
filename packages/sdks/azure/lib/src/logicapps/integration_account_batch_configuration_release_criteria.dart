// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_account_batch_configuration_release_criteria_recurrence.dart';

class const IntegrationAccountBatchConfigurationReleaseCriteria({
  /// The batch size in bytes for the Logic App Integration Batch Configuration.
  final pulumi.Input<int?>? batchSize,

  /// The message count for the Logic App Integration Batch Configuration.
  final pulumi.Input<int?>? messageCount,

  /// A `recurrence` block as documented below.
  final pulumi.Input<
    IntegrationAccountBatchConfigurationReleaseCriteriaRecurrence?
  >?
  recurrence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchSize': ?batchSize,
      'messageCount': ?messageCount,
      'recurrence':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationAccountBatchConfigurationReleaseCriteriaRecurrence,
            Map<String, dynamic>
          >(recurrence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchSize: pulumi.decodeOptionalInput(map['batchSize'], pulumi.decodeInt),
      messageCount: pulumi.decodeOptionalInput(
        map['messageCount'],
        pulumi.decodeInt,
      ),
      recurrence: pulumi.decodeOptionalObjectInput(
        map['recurrence'],
        IntegrationAccountBatchConfigurationReleaseCriteriaRecurrence.fromMap,
      ),
    );
  }
}
