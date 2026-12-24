// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cert_manager_private_key.dart';

/// Cert Manager Cert properties
class const CertManagerCertOptions({
  /// Lifetime of certificate. Must be specified using a Go time.Duration format (h|m|s). E.g. 240h for 240 hours and 45m for 45 minutes.
  required final pulumi.Input<String> duration,

  /// Configuration of certificate private key.
  required final pulumi.Input<CertManagerPrivateKey> privateKey,

  /// When to begin renewing certificate. Must be specified using a Go time.Duration format (h|m|s). E.g. 240h for 240 hours and 45m for 45 minutes.
  required final pulumi.Input<String> renewBefore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': duration,
      'privateKey':
          pulumi.Input.mapInputValue<
            CertManagerPrivateKey,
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
        CertManagerPrivateKey.fromMap,
      ),
      renewBefore: pulumi.decodeInput(map['renewBefore'], pulumi.decodeString),
    );
  }
}
