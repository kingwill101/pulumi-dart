// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_keys_key_signing_key_digest.dart';

class const GetKeysKeySigningKey({
  /// String mnemonic specifying the DNSSEC algorithm of this key. Immutable after creation time. Possible values are `ecdsap256sha256`, `ecdsap384sha384`, `rsasha1`, `rsasha256`, and `rsasha512`.
  required final pulumi.Input<String> algorithm,

  /// The time that this resource was created in the control plane. This is in RFC3339 text format.
  required final pulumi.Input<String> creationTime,

  /// A mutable string of at most 1024 characters associated with this resource for the user's convenience.
  required final pulumi.Input<String> description,

  /// A list of cryptographic hashes of the DNSKEY resource record associated with this DnsKey. These digests are needed to construct a DS record that points at this DNS key. Each contains:
  required final pulumi.Input<List<GetKeysKeySigningKeyDigest>> digests,

  /// The DS record based on the KSK record. This is used when [delegating](https://cloud.google.com/dns/docs/dnssec-advanced#subdelegation) DNSSEC-signed subdomains.
  required final pulumi.Input<String> dsRecord,

  /// Unique identifier for the resource; defined by the server.
  required final pulumi.Input<String> id,

  /// Active keys will be used to sign subsequent changes to the ManagedZone. Inactive keys will still be present as DNSKEY Resource Records for the use of resolvers validating existing signatures.
  required final pulumi.Input<bool> isActive,

  /// Length of the key in bits. Specified at creation time then immutable.
  required final pulumi.Input<int> keyLength,

  /// The key tag is a non-cryptographic hash of the a DNSKEY resource record associated with this DnsKey. The key tag can be used to identify a DNSKEY more quickly (but it is not a unique identifier). In particular, the key tag is used in a parent zone's DS record to point at the DNSKEY in this child ManagedZone. The key tag is a number in the range [0, 65535] and the algorithm to calculate it is specified in RFC4034 Appendix B.
  required final pulumi.Input<int> keyTag,

  /// Base64 encoded public half of this key.
  required final pulumi.Input<String> publicKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': algorithm,
      'creationTime': creationTime,
      'description': description,
      'digests':
          pulumi.Input.mapInputValue<
            List<GetKeysKeySigningKeyDigest>,
            List<Map<String, dynamic>>
          >(
            digests,
            (value) =>
                pulumi.Input.encodeList<
                  GetKeysKeySigningKeyDigest,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dsRecord': dsRecord,
      'id': id,
      'isActive': isActive,
      'keyLength': keyLength,
      'keyTag': keyTag,
      'publicKey': publicKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], pulumi.decodeString),
      creationTime: pulumi.decodeInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      digests: pulumi.decodeInput(
        map['digests'],
        (value) =>
            pulumi.decodeObjectList(value, GetKeysKeySigningKeyDigest.fromMap),
      ),
      dsRecord: pulumi.decodeInput(map['dsRecord'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isActive: pulumi.decodeInput(map['isActive'], pulumi.decodeBool),
      keyLength: pulumi.decodeInput(map['keyLength'], pulumi.decodeInt),
      keyTag: pulumi.decodeInput(map['keyTag'], pulumi.decodeInt),
      publicKey: pulumi.decodeInput(map['publicKey'], pulumi.decodeString),
    );
  }
}
