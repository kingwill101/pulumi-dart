// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceSecurity({
  /// Should SSL 3.0 be enabled on the backend of the gateway? Defaults to `false`.
  ///
  /// &gt; **Note:** This maps to the `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Backend.Protocols.Ssl30` field
  final pulumi.Input<bool?>? backendSsl30Enabled,

  /// Should TLS 1.0 be enabled on the backend of the gateway? Defaults to `false`.
  ///
  /// &gt; **Note:** This maps to the `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Backend.Protocols.Tls10` field
  final pulumi.Input<bool?>? backendTls10Enabled,

  /// Should TLS 1.1 be enabled on the backend of the gateway? Defaults to `false`.
  ///
  /// &gt; **Note:** This maps to the `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Backend.Protocols.Tls11` field
  final pulumi.Input<bool?>? backendTls11Enabled,
  final pulumi.Input<bool?>? enableBackendSsl30,
  final pulumi.Input<bool?>? enableBackendTls10,
  final pulumi.Input<bool?>? enableBackendTls11,
  final pulumi.Input<bool?>? enableFrontendSsl30,
  final pulumi.Input<bool?>? enableFrontendTls10,
  final pulumi.Input<bool?>? enableFrontendTls11,

  /// Should SSL 3.0 be enabled on the frontend of the gateway? Defaults to `false`.
  ///
  /// &gt; **Note:** This maps to the `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Protocols.Ssl30` field
  final pulumi.Input<bool?>? frontendSsl30Enabled,

  /// Should TLS 1.0 be enabled on the frontend of the gateway? Defaults to `false`.
  ///
  /// &gt; **Note:** This maps to the `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Protocols.Tls10` field
  final pulumi.Input<bool?>? frontendTls10Enabled,

  /// Should TLS 1.1 be enabled on the frontend of the gateway? Defaults to `false`.
  ///
  /// &gt; **Note:** This maps to the `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Protocols.Tls11` field
  final pulumi.Input<bool?>? frontendTls11Enabled,

  /// Should the `TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA` cipher be enabled? Defaults to `false`.
  ///
  /// &gt; **Note:** This maps to the `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA` field
  final pulumi.Input<bool?>? tlsEcdheEcdsaWithAes128CbcShaCiphersEnabled,

  /// Should the `TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA` cipher be enabled? Defaults to `false`.
  ///
  /// &gt; **Note:** This maps to the `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA` field
  final pulumi.Input<bool?>? tlsEcdheEcdsaWithAes256CbcShaCiphersEnabled,

  /// Should the `TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA` cipher be enabled? Defaults to `false`.
  ///
  /// &gt; **Note:** This maps to the `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA` field
  final pulumi.Input<bool?>? tlsEcdheRsaWithAes128CbcShaCiphersEnabled,

  /// Should the `TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA` cipher be enabled? Defaults to `false`.
  ///
  /// &gt; **Note:** This maps to the `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA` field
  final pulumi.Input<bool?>? tlsEcdheRsaWithAes256CbcShaCiphersEnabled,

  /// Should the `TLS_RSA_WITH_AES_128_CBC_SHA256` cipher be enabled? Defaults to `false`.
  ///
  /// &gt; **Note:** This maps to the `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TLS_RSA_WITH_AES_128_CBC_SHA256` field
  final pulumi.Input<bool?>? tlsRsaWithAes128CbcSha256CiphersEnabled,

  /// Should the `TLS_RSA_WITH_AES_128_CBC_SHA` cipher be enabled? Defaults to `false`.
  ///
  /// &gt; **Note:** This maps to the `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TLS_RSA_WITH_AES_128_CBC_SHA` field
  final pulumi.Input<bool?>? tlsRsaWithAes128CbcShaCiphersEnabled,

  /// Should the `TLS_RSA_WITH_AES_128_GCM_SHA256` cipher be enabled? Defaults to `false`.
  ///
  /// &gt; **Note:** This maps to the `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TLS_RSA_WITH_AES_128_GCM_SHA256` field
  final pulumi.Input<bool?>? tlsRsaWithAes128GcmSha256CiphersEnabled,

  /// Should the `TLS_RSA_WITH_AES_256_CBC_SHA256` cipher be enabled? Defaults to `false`.
  ///
  /// &gt; **Note:** This maps to the `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TLS_RSA_WITH_AES_256_CBC_SHA256` field
  final pulumi.Input<bool?>? tlsRsaWithAes256CbcSha256CiphersEnabled,

  /// Should the `TLS_RSA_WITH_AES_256_CBC_SHA` cipher be enabled? Defaults to `false`.
  ///
  /// &gt; **Note:** This maps to the `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TLS_RSA_WITH_AES_256_CBC_SHA` field
  final pulumi.Input<bool?>? tlsRsaWithAes256CbcShaCiphersEnabled,

  /// Should the `TLS_RSA_WITH_AES_256_GCM_SHA384` cipher be enabled? Defaults to `false`.
  ///
  /// &gt; **Note:** This maps to the `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TLS_RSA_WITH_AES_256_GCM_SHA384` field
  final pulumi.Input<bool?>? tlsRsaWithAes256GcmSha384CiphersEnabled,

  /// Should the `TLS_RSA_WITH_3DES_EDE_CBC_SHA` cipher be enabled for alL TLS versions (1.0, 1.1 and 1.2)?
  ///
  /// &gt; **Note:** This maps to the `Microsoft.WindowsAzure.ApiManagement.Gateway.Security.Ciphers.TripleDes168` field
  final pulumi.Input<bool?>? tripleDesCiphersEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendSsl30Enabled': ?backendSsl30Enabled,
      'backendTls10Enabled': ?backendTls10Enabled,
      'backendTls11Enabled': ?backendTls11Enabled,
      'enableBackendSsl30': ?enableBackendSsl30,
      'enableBackendTls10': ?enableBackendTls10,
      'enableBackendTls11': ?enableBackendTls11,
      'enableFrontendSsl30': ?enableFrontendSsl30,
      'enableFrontendTls10': ?enableFrontendTls10,
      'enableFrontendTls11': ?enableFrontendTls11,
      'frontendSsl30Enabled': ?frontendSsl30Enabled,
      'frontendTls10Enabled': ?frontendTls10Enabled,
      'frontendTls11Enabled': ?frontendTls11Enabled,
      'tlsEcdheEcdsaWithAes128CbcShaCiphersEnabled':
          ?tlsEcdheEcdsaWithAes128CbcShaCiphersEnabled,
      'tlsEcdheEcdsaWithAes256CbcShaCiphersEnabled':
          ?tlsEcdheEcdsaWithAes256CbcShaCiphersEnabled,
      'tlsEcdheRsaWithAes128CbcShaCiphersEnabled':
          ?tlsEcdheRsaWithAes128CbcShaCiphersEnabled,
      'tlsEcdheRsaWithAes256CbcShaCiphersEnabled':
          ?tlsEcdheRsaWithAes256CbcShaCiphersEnabled,
      'tlsRsaWithAes128CbcSha256CiphersEnabled':
          ?tlsRsaWithAes128CbcSha256CiphersEnabled,
      'tlsRsaWithAes128CbcShaCiphersEnabled':
          ?tlsRsaWithAes128CbcShaCiphersEnabled,
      'tlsRsaWithAes128GcmSha256CiphersEnabled':
          ?tlsRsaWithAes128GcmSha256CiphersEnabled,
      'tlsRsaWithAes256CbcSha256CiphersEnabled':
          ?tlsRsaWithAes256CbcSha256CiphersEnabled,
      'tlsRsaWithAes256CbcShaCiphersEnabled':
          ?tlsRsaWithAes256CbcShaCiphersEnabled,
      'tlsRsaWithAes256GcmSha384CiphersEnabled':
          ?tlsRsaWithAes256GcmSha384CiphersEnabled,
      'tripleDesCiphersEnabled': ?tripleDesCiphersEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendSsl30Enabled: pulumi.decodeOptionalInput(
        map['backendSsl30Enabled'],
        pulumi.decodeBool,
      ),
      backendTls10Enabled: pulumi.decodeOptionalInput(
        map['backendTls10Enabled'],
        pulumi.decodeBool,
      ),
      backendTls11Enabled: pulumi.decodeOptionalInput(
        map['backendTls11Enabled'],
        pulumi.decodeBool,
      ),
      enableBackendSsl30: pulumi.decodeOptionalInput(
        map['enableBackendSsl30'],
        pulumi.decodeBool,
      ),
      enableBackendTls10: pulumi.decodeOptionalInput(
        map['enableBackendTls10'],
        pulumi.decodeBool,
      ),
      enableBackendTls11: pulumi.decodeOptionalInput(
        map['enableBackendTls11'],
        pulumi.decodeBool,
      ),
      enableFrontendSsl30: pulumi.decodeOptionalInput(
        map['enableFrontendSsl30'],
        pulumi.decodeBool,
      ),
      enableFrontendTls10: pulumi.decodeOptionalInput(
        map['enableFrontendTls10'],
        pulumi.decodeBool,
      ),
      enableFrontendTls11: pulumi.decodeOptionalInput(
        map['enableFrontendTls11'],
        pulumi.decodeBool,
      ),
      frontendSsl30Enabled: pulumi.decodeOptionalInput(
        map['frontendSsl30Enabled'],
        pulumi.decodeBool,
      ),
      frontendTls10Enabled: pulumi.decodeOptionalInput(
        map['frontendTls10Enabled'],
        pulumi.decodeBool,
      ),
      frontendTls11Enabled: pulumi.decodeOptionalInput(
        map['frontendTls11Enabled'],
        pulumi.decodeBool,
      ),
      tlsEcdheEcdsaWithAes128CbcShaCiphersEnabled: pulumi.decodeOptionalInput(
        map['tlsEcdheEcdsaWithAes128CbcShaCiphersEnabled'],
        pulumi.decodeBool,
      ),
      tlsEcdheEcdsaWithAes256CbcShaCiphersEnabled: pulumi.decodeOptionalInput(
        map['tlsEcdheEcdsaWithAes256CbcShaCiphersEnabled'],
        pulumi.decodeBool,
      ),
      tlsEcdheRsaWithAes128CbcShaCiphersEnabled: pulumi.decodeOptionalInput(
        map['tlsEcdheRsaWithAes128CbcShaCiphersEnabled'],
        pulumi.decodeBool,
      ),
      tlsEcdheRsaWithAes256CbcShaCiphersEnabled: pulumi.decodeOptionalInput(
        map['tlsEcdheRsaWithAes256CbcShaCiphersEnabled'],
        pulumi.decodeBool,
      ),
      tlsRsaWithAes128CbcSha256CiphersEnabled: pulumi.decodeOptionalInput(
        map['tlsRsaWithAes128CbcSha256CiphersEnabled'],
        pulumi.decodeBool,
      ),
      tlsRsaWithAes128CbcShaCiphersEnabled: pulumi.decodeOptionalInput(
        map['tlsRsaWithAes128CbcShaCiphersEnabled'],
        pulumi.decodeBool,
      ),
      tlsRsaWithAes128GcmSha256CiphersEnabled: pulumi.decodeOptionalInput(
        map['tlsRsaWithAes128GcmSha256CiphersEnabled'],
        pulumi.decodeBool,
      ),
      tlsRsaWithAes256CbcSha256CiphersEnabled: pulumi.decodeOptionalInput(
        map['tlsRsaWithAes256CbcSha256CiphersEnabled'],
        pulumi.decodeBool,
      ),
      tlsRsaWithAes256CbcShaCiphersEnabled: pulumi.decodeOptionalInput(
        map['tlsRsaWithAes256CbcShaCiphersEnabled'],
        pulumi.decodeBool,
      ),
      tlsRsaWithAes256GcmSha384CiphersEnabled: pulumi.decodeOptionalInput(
        map['tlsRsaWithAes256GcmSha384CiphersEnabled'],
        pulumi.decodeBool,
      ),
      tripleDesCiphersEnabled: pulumi.decodeOptionalInput(
        map['tripleDesCiphersEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
