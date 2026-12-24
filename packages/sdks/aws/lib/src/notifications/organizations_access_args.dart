// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organizations_access_timeouts.dart';

/// {@template pulumi_notifications_organizations_access_organizations_access_args_doc}
/// The set of arguments for OrganizationsAccess.
/// {@endtemplate}
/// {@macro pulumi_notifications_organizations_access_organizations_access_args_doc}
class const OrganizationsAccessArgs({
  /// Whether to enable organizations access for AWS User Notifications in AWS Organizations. When set to `true`, enables organizations access. When set to `false`, disables organizations access.
  required final pulumi.Input<bool> enabled,
  final pulumi.Input<OrganizationsAccessTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationsAccessTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        OrganizationsAccessTimeouts.fromMap,
      ),
    );
  }
}
