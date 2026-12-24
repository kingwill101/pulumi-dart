// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'teams_account_settings.dart';

/// Input properties used for looking up and filtering TeamsAccount resources.
class const TeamsAccountState({
  /// Specify the Cloudflare account identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,

  /// Specify account settings.
  final pulumi.Input<TeamsAccountSettings?>? settings,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            TeamsAccountSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        TeamsAccountSettings.fromMap,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
