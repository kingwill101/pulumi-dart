// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_advanced_security_options_master_user_options.dart';

class const DomainAdvancedSecurityOptions({
  /// Whether advanced security is enabled.
  required final pulumi.Input<bool> enabled,

  /// Whether the internal user database is enabled. If not set, defaults to `false` by the AWS API.
  final pulumi.Input<bool?>? internalUserDatabaseEnabled,

  /// Configuration block for the main user. Detailed below.
  final pulumi.Input<DomainAdvancedSecurityOptionsMasterUserOptions?>?
  masterUserOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'internalUserDatabaseEnabled': ?internalUserDatabaseEnabled,
      'masterUserOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainAdvancedSecurityOptionsMasterUserOptions,
            Map<String, dynamic>
          >(masterUserOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      internalUserDatabaseEnabled: pulumi.decodeOptionalInput(
        map['internalUserDatabaseEnabled'],
        pulumi.decodeBool,
      ),
      masterUserOptions: pulumi.decodeOptionalObjectInput(
        map['masterUserOptions'],
        DomainAdvancedSecurityOptionsMasterUserOptions.fromMap,
      ),
    );
  }
}
