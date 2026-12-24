// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_filter.dart';
import 'get_account_legacy_flags.dart';
import 'get_account_managed_by.dart';
import 'get_account_settings.dart';

/// Result data returned by getAccount.
class const GetAccountResult({
  /// Account identifier tag.
  final String? accountId,

  /// Timestamp for the creation of the account
  final String? createdOn,
  final GetAccountFilter? filter,

  /// Account identifier tag.
  final String? id,

  /// Legacy account flags.
  final GetAccountLegacyFlags? legacyFlags,

  /// Parent container details
  final GetAccountManagedBy? managedBy,

  /// Account name. When creating or updating an account, the name is limited to 65 UTF-8 bytes.
  final String? name,

  /// Account settings
  final GetAccountSettings? settings,

  /// Available values: "standard", "enterprise".
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdOn': ?createdOn,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'legacyFlags': ?legacyFlags?.toMap(),
      'managedBy': ?managedBy?.toMap(),
      'name': ?name,
      'settings': ?settings?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetAccountFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      legacyFlags: pulumi.decodeNullableObject(
        map['legacyFlags'],
        GetAccountLegacyFlags.fromMap,
      ),
      managedBy: pulumi.decodeNullableObject(
        map['managedBy'],
        GetAccountManagedBy.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      settings: pulumi.decodeNullableObject(
        map['settings'],
        GetAccountSettings.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
