import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthUserPasswordHash({
  /// The algorithm that produced hash: argon2, bcrypt, md5, phpass, scrypt, scryptModified, sha.
  required final pulumi.Input<String> algorithm,

  /// The scrypt CPU cost, a power of two from 2 to 65536. Defaults to 8. Only for scrypt.
  final pulumi.Input<int?>? cpuCost,

  /// The password hash, 8 to 256 characters, as the other system stored it. An argon2, bcrypt or phpass hash carries its own parameters; sha and scrypt take theirs from the settings below.
  required final pulumi.Input<String> hash,

  /// The scrypt hash length, from 16 to 128. Defaults to 64. Only for scrypt.
  final pulumi.Input<int?>? length,

  /// The scrypt memory cost, from 1 to 16. Defaults to 14. Only for scrypt.
  final pulumi.Input<int?>? memoryCost,

  /// The scrypt parallelization cost, from 1 to 4. Defaults to 1. Only for scrypt.
  final pulumi.Input<int?>? parallelCost,

  /// The salt the password was hashed with, up to 128 characters. Required for scrypt and scryptModified, and only for them.
  final pulumi.Input<String?>? salt,

  /// The salt separator, up to 128 characters. Required for scryptModified, and only for it.
  final pulumi.Input<String?>? saltSeparator,

  /// The SHA variant for sha: sha1, sha224, sha256, sha384, sha512/224, sha512/256, sha512, sha3-224, sha3-256, sha3-384, sha3-512. Appwrite's default applies when unset. Only for sha.
  final pulumi.Input<String?>? shaVersion,

  /// The signer key, up to 128 characters. Required for scryptModified, and only for it.
  final pulumi.Input<String?>? signerKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': algorithm,
      'cpuCost': ?cpuCost,
      'hash': hash,
      'length': ?length,
      'memoryCost': ?memoryCost,
      'parallelCost': ?parallelCost,
      'salt': ?salt,
      'saltSeparator': ?saltSeparator,
      'shaVersion': ?shaVersion,
      'signerKey': ?signerKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], pulumi.decodeString),
      cpuCost: pulumi.decodeOptionalInput(map['cpuCost'], pulumi.decodeInt),
      hash: pulumi.decodeInput(map['hash'], pulumi.decodeString),
      length: pulumi.decodeOptionalInput(map['length'], pulumi.decodeInt),
      memoryCost: pulumi.decodeOptionalInput(
        map['memoryCost'],
        pulumi.decodeInt,
      ),
      parallelCost: pulumi.decodeOptionalInput(
        map['parallelCost'],
        pulumi.decodeInt,
      ),
      salt: pulumi.decodeOptionalInput(map['salt'], pulumi.decodeString),
      saltSeparator: pulumi.decodeOptionalInput(
        map['saltSeparator'],
        pulumi.decodeString,
      ),
      shaVersion: pulumi.decodeOptionalInput(
        map['shaVersion'],
        pulumi.decodeString,
      ),
      signerKey: pulumi.decodeOptionalInput(
        map['signerKey'],
        pulumi.decodeString,
      ),
    );
  }
}
