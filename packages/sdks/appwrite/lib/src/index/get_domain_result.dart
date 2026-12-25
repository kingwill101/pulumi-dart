import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDomain.
class const GetDomainResult({
  final List<String>? appwriteNameservers,
  final bool? autoRenewal,
  final String? createdAt,
  final String? domain,
  final String? expiresAt,
  final String? id,
  final bool? nameserversVerified,
  final String? organizationId,
  final String? registrar,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appwriteNameservers': ?appwriteNameservers,
      'autoRenewal': ?autoRenewal,
      'createdAt': ?createdAt,
      'domain': ?domain,
      'expiresAt': ?expiresAt,
      'id': ?id,
      'nameserversVerified': ?nameserversVerified,
      'organizationId': ?organizationId,
      'registrar': ?registrar,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appwriteNameservers: pulumi.decodeOptional(
        map['appwriteNameservers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autoRenewal: pulumi.decodeOptional(map['autoRenewal'], pulumi.decodeBool),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      expiresAt: pulumi.decodeOptional(map['expiresAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      nameserversVerified: pulumi.decodeOptional(
        map['nameserversVerified'],
        pulumi.decodeBool,
      ),
      organizationId: pulumi.decodeOptional(
        map['organizationId'],
        pulumi.decodeString,
      ),
      registrar: pulumi.decodeOptional(map['registrar'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
