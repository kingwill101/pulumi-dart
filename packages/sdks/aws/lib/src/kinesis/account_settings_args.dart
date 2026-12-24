// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_settings_minimum_throughput_billing_commitment.dart';

/// {@template pulumi_kinesis_account_settings_account_settings_args_doc}
/// The set of arguments for AccountSettings.
/// {@endtemplate}
/// {@macro pulumi_kinesis_account_settings_account_settings_args_doc}
class const AccountSettingsArgs({
  /// Minimum throughput billing commitment configuration. Detailed below.
  final pulumi.Input<AccountSettingsMinimumThroughputBillingCommitment?>?
  minimumThroughputBillingCommitment,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minimumThroughputBillingCommitment':
          ?pulumi.Input.mapOptionalInputValue<
            AccountSettingsMinimumThroughputBillingCommitment,
            Map<String, dynamic>
          >(minimumThroughputBillingCommitment, (value) => value.toMap()),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minimumThroughputBillingCommitment: pulumi.decodeOptionalObjectInput(
        map['minimumThroughputBillingCommitment'],
        AccountSettingsMinimumThroughputBillingCommitment.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
