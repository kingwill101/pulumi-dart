// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPublicKey.
class const GetPublicKeyResult({
  /// The name of the algorithm used by the given private key. Possible values are: `RSA`, `ECDSA`, `ED25519`.
  final String? algorithm,

  /// Unique identifier for this data source: hexadecimal representation of the SHA1 checksum of the data source.
  final String? id,

  /// The private key (in  [OpenSSH PEM (RFC 4716)](https://datatracker.ietf.org/doc/html/rfc4716) format) to extract the public key from. This is *mutually exclusive* with `privateKeyPem`. Currently-supported algorithms for keys are: `RSA`, `ECDSA`, `ED25519`.
  final String? privateKeyOpenssh,

  /// The private key (in [PEM (RFC 1421)](https://datatracker.ietf.org/doc/html/rfc1421) format) to extract the public key from. This is *mutually exclusive* with `privateKeyOpenssh`. Currently-supported algorithms for keys are: `RSA`, `ECDSA`, `ED25519`.
  final String? privateKeyPem,

  /// The fingerprint of the public key data in OpenSSH MD5 hash format, e.g. `aa:bb:cc:...`. Only available if the selected private key format is compatible, as per the rules for `publicKeyOpenssh` and ECDSA P224 limitations.
  final String? publicKeyFingerprintMd5,

  /// The fingerprint of the public key data in OpenSSH SHA256 hash format, e.g. `SHA256:...`. Only available if the selected private key format is compatible, as per the rules for `publicKeyOpenssh` and ECDSA P224 limitations.
  final String? publicKeyFingerprintSha256,

  /// The public key, in  [OpenSSH PEM (RFC 4716)](https://datatracker.ietf.org/doc/html/rfc4716) format. This is also known as ['Authorized Keys'](https://www.ssh.com/academy/ssh/authorized_keys/openssh#format-of-the-authorized-keys-file) format. This is not populated for `ECDSA` with curve `P224`, as it is not supported. **NOTE**: the [underlying](https://pkg.go.dev/encoding/pem#Encode) [libraries](https://pkg.go.dev/golang.org/x/crypto/ssh#MarshalAuthorizedKey) that generate this value append a `\n` at the end of the PEM. In case this disrupts your use case, we recommend using `trimspace()`.
  final String? publicKeyOpenssh,

  /// The public key, in [PEM (RFC 1421)](https://datatracker.ietf.org/doc/html/rfc1421) format. **NOTE**: the [underlying](https://pkg.go.dev/encoding/pem#Encode) [libraries](https://pkg.go.dev/golang.org/x/crypto/ssh#MarshalAuthorizedKey) that generate this value append a `\n` at the end of the PEM. In case this disrupts your use case, we recommend using `trimspace()`.
  final String? publicKeyPem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': ?algorithm,
      'id': ?id,
      'privateKeyOpenssh': ?privateKeyOpenssh,
      'privateKeyPem': ?privateKeyPem,
      'publicKeyFingerprintMd5': ?publicKeyFingerprintMd5,
      'publicKeyFingerprintSha256': ?publicKeyFingerprintSha256,
      'publicKeyOpenssh': ?publicKeyOpenssh,
      'publicKeyPem': ?publicKeyPem,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeOptional(map['algorithm'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      privateKeyOpenssh: pulumi.decodeOptional(
        map['privateKeyOpenssh'],
        pulumi.decodeString,
      ),
      privateKeyPem: pulumi.decodeOptional(
        map['privateKeyPem'],
        pulumi.decodeString,
      ),
      publicKeyFingerprintMd5: pulumi.decodeOptional(
        map['publicKeyFingerprintMd5'],
        pulumi.decodeString,
      ),
      publicKeyFingerprintSha256: pulumi.decodeOptional(
        map['publicKeyFingerprintSha256'],
        pulumi.decodeString,
      ),
      publicKeyOpenssh: pulumi.decodeOptional(
        map['publicKeyOpenssh'],
        pulumi.decodeString,
      ),
      publicKeyPem: pulumi.decodeOptional(
        map['publicKeyPem'],
        pulumi.decodeString,
      ),
    );
  }
}
