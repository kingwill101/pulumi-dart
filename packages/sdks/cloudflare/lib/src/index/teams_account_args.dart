// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'teams_account_settings.dart';

/// {@template pulumi_index_teams_account_teams_account_args_doc}
/// The set of arguments for TeamsAccount.
/// {@endtemplate}
/// {@macro pulumi_index_teams_account_teams_account_args_doc}
class const TeamsAccountArgs({
  /// Specify the Cloudflare account identifier.
  required final pulumi.Input<String> accountId,

  /// Specify account settings.
  final pulumi.Input<TeamsAccountSettings?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsAccountSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        TeamsAccountSettings.fromMap,
      ),
    );
  }
}
