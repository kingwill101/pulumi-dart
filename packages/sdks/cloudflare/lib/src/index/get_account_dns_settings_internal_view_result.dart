// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_dns_settings_internal_view_filter.dart';

/// Result data returned by getAccountDnsSettingsInternalView.
class const GetAccountDnsSettingsInternalViewResult({
  /// Identifier.
  final String? accountId,

  /// When the view was created.
  final String? createdTime,
  final GetAccountDnsSettingsInternalViewFilter? filter,

  /// Identifier.
  final String? id,

  /// When the view was last modified.
  final String? modifiedTime,

  /// The name of the view.
  final String? name,

  /// Identifier.
  final String? viewId,

  /// The list of zones linked to this view.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdTime': ?createdTime,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'modifiedTime': ?modifiedTime,
      'name': ?name,
      'viewId': ?viewId,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetAccountDnsSettingsInternalViewFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modifiedTime: pulumi.decodeOptional(
        map['modifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      viewId: pulumi.decodeOptional(map['viewId'], pulumi.decodeString),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
