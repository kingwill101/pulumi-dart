// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_advanced_security_options_jwt_options.dart';
import 'domain_advanced_security_options_master_user_options.dart';

class const DomainAdvancedSecurityOptions({
  /// Whether Anonymous auth is enabled. Enables fine-grained access control on an existing domain. Ignored unless `advancedSecurityOptions` are enabled. _Can only be enabled on an existing domain._
  final pulumi.Input<bool?>? anonymousAuthEnabled,

  /// Whether advanced security is enabled.
  required final pulumi.Input<bool> enabled,

  /// Whether the internal user database is enabled. Default is `false`.
  final pulumi.Input<bool?>? internalUserDatabaseEnabled,

  /// Configuration block for JWT authentication. Requires OpenSearch 2.11 or later. Detailed below.
  final pulumi.Input<DomainAdvancedSecurityOptionsJwtOptions?>? jwtOptions,

  /// Configuration block for the main user. Detailed below.
  final pulumi.Input<DomainAdvancedSecurityOptionsMasterUserOptions?>?
  masterUserOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anonymousAuthEnabled': ?anonymousAuthEnabled,
      'enabled': enabled,
      'internalUserDatabaseEnabled': ?internalUserDatabaseEnabled,
      'jwtOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainAdvancedSecurityOptionsJwtOptions,
            Map<String, dynamic>
          >(jwtOptions, (value) => value.toMap()),
      'masterUserOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainAdvancedSecurityOptionsMasterUserOptions,
            Map<String, dynamic>
          >(masterUserOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anonymousAuthEnabled: pulumi.decodeOptionalInput(
        map['anonymousAuthEnabled'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      internalUserDatabaseEnabled: pulumi.decodeOptionalInput(
        map['internalUserDatabaseEnabled'],
        pulumi.decodeBool,
      ),
      jwtOptions: pulumi.decodeOptionalObjectInput(
        map['jwtOptions'],
        DomainAdvancedSecurityOptionsJwtOptions.fromMap,
      ),
      masterUserOptions: pulumi.decodeOptionalObjectInput(
        map['masterUserOptions'],
        DomainAdvancedSecurityOptionsMasterUserOptions.fromMap,
      ),
    );
  }
}
