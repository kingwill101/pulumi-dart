// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_settings_timeouts.dart';

/// {@template pulumi_quicksight_account_settings_account_settings_args_doc}
/// The set of arguments for AccountSettings.
/// {@endtemplate}
/// {@macro pulumi_quicksight_account_settings_account_settings_args_doc}
class const AccountSettingsArgs({
  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Default namespace for this Amazon Web Services account. Currently, the default is `default`.
  final pulumi.Input<String?>? defaultNamespace,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether to prevent the Amazon QuickSight account from being deleted. If `true`, it does not allow the account to be deleted and results in an error message if a user tries to make a DeleteAccountSubscription request. If `false`, it will allow the account to be deleted.
  final pulumi.Input<bool?>? terminationProtectionEnabled,
  final pulumi.Input<AccountSettingsTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'defaultNamespace': ?defaultNamespace,
      'region': ?region,
      'terminationProtectionEnabled': ?terminationProtectionEnabled,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AccountSettingsTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      defaultNamespace: pulumi.decodeOptionalInput(
        map['defaultNamespace'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      terminationProtectionEnabled: pulumi.decodeOptionalInput(
        map['terminationProtectionEnabled'],
        pulumi.decodeBool,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AccountSettingsTimeouts.fromMap,
      ),
    );
  }
}
