// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'acl_config_idp_config_external_idp_config.dart';

class const AclConfigIdpConfig({
  /// External third party identity provider config.
  /// Structure is documented below.
  final pulumi.Input<AclConfigIdpConfigExternalIdpConfig?>? externalIdpConfig,

  /// Identity provider type.
  /// Possible values are: `GSUITE`, `THIRD_PARTY`.
  final pulumi.Input<String?>? idpType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalIdpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AclConfigIdpConfigExternalIdpConfig,
            Map<String, dynamic>
          >(externalIdpConfig, (value) => value.toMap()),
      'idpType': ?idpType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalIdpConfig: pulumi.decodeOptionalObjectInput(
        map['externalIdpConfig'],
        AclConfigIdpConfigExternalIdpConfig.fromMap,
      ),
      idpType: pulumi.decodeOptionalInput(map['idpType'], pulumi.decodeString),
    );
  }
}
