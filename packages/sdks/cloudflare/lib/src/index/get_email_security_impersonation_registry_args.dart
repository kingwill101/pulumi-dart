// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_security_impersonation_registry_filter.dart';

/// {@template pulumi_index_get_email_security_impersonation_registry_get_email_security_impersonation_registry_args_doc}
/// Arguments for getEmailSecurityImpersonationRegistry.
/// {@endtemplate}
/// {@macro pulumi_index_get_email_security_impersonation_registry_get_email_security_impersonation_registry_args_doc}
class const GetEmailSecurityImpersonationRegistryArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetEmailSecurityImpersonationRegistryFilter?>? filter,

  /// Impersonation registry entry identifier
  final pulumi.Input<String?>? impersonationRegistryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetEmailSecurityImpersonationRegistryFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'impersonationRegistryId': ?impersonationRegistryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetEmailSecurityImpersonationRegistryFilter.fromMap,
      ),
      impersonationRegistryId: pulumi.decodeOptionalInput(
        map['impersonationRegistryId'],
        pulumi.decodeString,
      ),
    );
  }
}
