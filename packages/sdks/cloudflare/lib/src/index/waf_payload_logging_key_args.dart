// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_waf_payload_logging_key_waf_payload_logging_key_args_doc}
/// The set of arguments for WafPayloadLoggingKey.
/// {@endtemplate}
/// {@macro pulumi_index_waf_payload_logging_key_waf_payload_logging_key_args_doc}
class WafPayloadLoggingKeyArgs {
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId;
  /// Defines the X25519 public key, as standard base64 of exactly 32 bytes, that encrypts matched payloads. Cloudflare stores only the public key; keep the private key to decrypt logged payloads.
  final pulumi.Input<String> publicKey;
  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId;

  /// Creates a new [WafPayloadLoggingKeyArgs].
  /// [accountId] The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  /// [publicKey] Defines the X25519 public key, as standard base64 of exactly 32 bytes, that encrypts matched payloads. Cloudflare stores only the public key; keep the private key to decrypt logged payloads.
  /// [zoneId] The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  const WafPayloadLoggingKeyArgs({
    this.accountId,
    required this.publicKey,
    this.zoneId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'publicKey': publicKey,
      'zoneId': ?zoneId,
    };
  }

  factory WafPayloadLoggingKeyArgs.fromMap(Map<String, dynamic> map) {
    return WafPayloadLoggingKeyArgs(
      accountId: (() { final guardedValue = map['accountId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      publicKey: pulumi.Input.fromValue(map['publicKey'] as String),
      zoneId: (() { final guardedValue = map['zoneId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
