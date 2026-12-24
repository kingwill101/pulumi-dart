// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_config.dart';
import 'kerberos_config.dart';

/// Security related configuration, including encryption, Kerberos, etc.
class const SecurityConfig({
  /// Optional. Identity related configuration, including service account based secure multi-tenancy user mappings.
  final pulumi.Input<IdentityConfig?>? identityConfig,

  /// Optional. Kerberos related configuration.
  final pulumi.Input<KerberosConfig?>? kerberosConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityConfig,
            Map<String, dynamic>
          >(identityConfig, (value) => value.toMap()),
      'kerberosConfig':
          ?pulumi.Input.mapOptionalInputValue<
            KerberosConfig,
            Map<String, dynamic>
          >(kerberosConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityConfig: pulumi.decodeOptionalObjectInput(
        map['identityConfig'],
        IdentityConfig.fromMap,
      ),
      kerberosConfig: pulumi.decodeOptionalObjectInput(
        map['kerberosConfig'],
        KerberosConfig.fromMap,
      ),
    );
  }
}
