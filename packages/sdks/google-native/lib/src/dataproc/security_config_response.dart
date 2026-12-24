// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_config_response.dart';
import 'kerberos_config_response.dart';

/// Security related configuration, including encryption, Kerberos, etc.
class const SecurityConfigResponse({
  /// Optional. Identity related configuration, including service account based secure multi-tenancy user mappings.
  required final pulumi.Input<IdentityConfigResponse> identityConfig,

  /// Optional. Kerberos related configuration.
  required final pulumi.Input<KerberosConfigResponse> kerberosConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityConfig':
          pulumi.Input.mapInputValue<
            IdentityConfigResponse,
            Map<String, dynamic>
          >(identityConfig, (value) => value.toMap()),
      'kerberosConfig':
          pulumi.Input.mapInputValue<
            KerberosConfigResponse,
            Map<String, dynamic>
          >(kerberosConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityConfig: pulumi.decodeObjectInput(
        map['identityConfig'],
        IdentityConfigResponse.fromMap,
      ),
      kerberosConfig: pulumi.decodeObjectInput(
        map['kerberosConfig'],
        KerberosConfigResponse.fromMap,
      ),
    );
  }
}
