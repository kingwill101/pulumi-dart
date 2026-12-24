// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedZoneDnssecConfigDefaultKeySpec({
  /// String mnemonic specifying the DNSSEC algorithm of this key
  /// Possible values are: `ecdsap256sha256`, `ecdsap384sha384`, `rsasha1`, `rsasha256`, `rsasha512`.
  final pulumi.Input<String?>? algorithm,

  /// Length of the keys in bits
  final pulumi.Input<int?>? keyLength,

  /// Specifies whether this is a key signing key (KSK) or a zone
  /// signing key (ZSK). Key signing keys have the Secure Entry
  /// Point flag set and, when active, will only be used to sign
  /// resource record sets of type DNSKEY. Zone signing keys do
  /// not have the Secure Entry Point flag set and will be used
  /// to sign all other types of resource record sets.
  /// Possible values are: `keySigning`, `zoneSigning`.
  final pulumi.Input<String?>? keyType,

  /// Identifies what kind of resource this is
  final pulumi.Input<String?>? kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': ?algorithm,
      'keyLength': ?keyLength,
      'keyType': ?keyType,
      'kind': ?kind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeOptionalInput(
        map['algorithm'],
        pulumi.decodeString,
      ),
      keyLength: pulumi.decodeOptionalInput(map['keyLength'], pulumi.decodeInt),
      keyType: pulumi.decodeOptionalInput(map['keyType'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
    );
  }
}
