// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cert_manager_private_key_response.dart';

/// Cert Manager CA Cert properties
class CertManagerCertOptionsResponse {
  /// Duration of CA cert.
  final pulumi.Input<String> duration;

  /// Cert Manager private key.
  final pulumi.Input<CertManagerPrivateKeyResponse> privateKey;

  /// Renew before time of CA cert.
  final pulumi.Input<String> renewBefore;

  /// Creates a new [CertManagerCertOptionsResponse].
  /// [duration] Duration of CA cert.
  /// [privateKey] Cert Manager private key.
  /// [renewBefore] Renew before time of CA cert.
  new({
    pulumi.Input<String>? duration,
    required this.privateKey,
    pulumi.Input<String>? renewBefore,
  }) : duration = duration ?? pulumi.Input.fromValue('720h'),
       renewBefore = renewBefore ?? pulumi.Input.fromValue('240h');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': duration,
      'privateKey':
          pulumi.Input.mapInputValue<
            CertManagerPrivateKeyResponse,
            Map<String, dynamic>
          >(privateKey, (value) => value.toMap()),
      'renewBefore': renewBefore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      privateKey: pulumi.decodeObjectInput(
        map['privateKey'],
        CertManagerPrivateKeyResponse.fromMap,
      ),
      renewBefore: pulumi.decodeInput(map['renewBefore'], pulumi.decodeString),
    );
  }
}
