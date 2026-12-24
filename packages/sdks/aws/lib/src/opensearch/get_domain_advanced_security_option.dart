// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_domain_advanced_security_option_jwt_option.dart';

class const GetDomainAdvancedSecurityOption({
  /// Whether Anonymous auth is enabled.
  required final pulumi.Input<bool> anonymousAuthEnabled,

  /// Enabled disabled toggle for off-peak update window
  required final pulumi.Input<bool> enabled,

  /// Whether the internal user database is enabled.
  required final pulumi.Input<bool> internalUserDatabaseEnabled,

  /// Block for JWT authentication.
  required final pulumi.Input<List<GetDomainAdvancedSecurityOptionJwtOption>>
  jwtOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anonymousAuthEnabled': anonymousAuthEnabled,
      'enabled': enabled,
      'internalUserDatabaseEnabled': internalUserDatabaseEnabled,
      'jwtOptions':
          pulumi.Input.mapInputValue<
            List<GetDomainAdvancedSecurityOptionJwtOption>,
            List<Map<String, dynamic>>
          >(
            jwtOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetDomainAdvancedSecurityOptionJwtOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anonymousAuthEnabled: pulumi.decodeInput(
        map['anonymousAuthEnabled'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      internalUserDatabaseEnabled: pulumi.decodeInput(
        map['internalUserDatabaseEnabled'],
        pulumi.decodeBool,
      ),
      jwtOptions: pulumi.decodeInput(
        map['jwtOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainAdvancedSecurityOptionJwtOption.fromMap,
        ),
      ),
    );
  }
}
