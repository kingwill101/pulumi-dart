// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainAssociationSubDomain({
  /// Branch name setting for the subdomain.
  required final pulumi.Input<String> branchName,

  /// DNS record for the subdomain in a space-prefixed and space-delimited format (` CNAME &lt;target&gt;`).
  final pulumi.Input<String?>? dnsRecord,

  /// Prefix setting for the subdomain.
  required final pulumi.Input<String> prefix,

  /// Verified status of the subdomain.
  final pulumi.Input<bool?>? verified,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branchName': branchName,
      'dnsRecord': ?dnsRecord,
      'prefix': prefix,
      'verified': ?verified,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branchName: pulumi.decodeInput(map['branchName'], pulumi.decodeString),
      dnsRecord: pulumi.decodeOptionalInput(
        map['dnsRecord'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      verified: pulumi.decodeOptionalInput(map['verified'], pulumi.decodeBool),
    );
  }
}
