// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sds_config.dart';
import 'tls_validation_context_validation_source.dart';

/// [Deprecated] Defines the mechanism to obtain the Certificate Authority certificate to validate the client/server certificate. validate the client/server certificate.
class const TlsValidationContext({
  /// The path to the file holding the CA certificate to validate the client or server certificate.
  final pulumi.Input<String?>? certificatePath,

  /// Specifies the config to retrieve certificates through SDS. This field is applicable only if tlsCertificateSource is set to USE_SDS.
  final pulumi.Input<SdsConfig?>? sdsConfig,

  /// Defines how TLS certificates are obtained.
  final pulumi.Input<TlsValidationContextValidationSource?>? validationSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificatePath': ?certificatePath,
      'sdsConfig':
          ?pulumi.Input.mapOptionalInputValue<SdsConfig, Map<String, dynamic>>(
            sdsConfig,
            (value) => value.toMap(),
          ),
      'validationSource':
          ?pulumi.Input.mapOptionalInputValue<
            TlsValidationContextValidationSource,
            String
          >(validationSource, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificatePath: pulumi.decodeOptionalInput(
        map['certificatePath'],
        pulumi.decodeString,
      ),
      sdsConfig: pulumi.decodeOptionalObjectInput(
        map['sdsConfig'],
        SdsConfig.fromMap,
      ),
      validationSource: pulumi.decodeEnumOptionalInput(
        map['validationSource'],
        TlsValidationContextValidationSource.fromValue,
      ),
    );
  }
}
