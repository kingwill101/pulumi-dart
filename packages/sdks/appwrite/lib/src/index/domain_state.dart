import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Domain resources.
class const DomainState({
  /// The nameservers Appwrite serves this domain's zone from. Point the domain's registrar at these to delegate DNS to Appwrite.
  final pulumi.Input<List<String>?>? appwriteNameservers,

  /// Whether a domain registered through Appwrite renews automatically.
  final pulumi.Input<bool?>? autoRenewal,

  /// The domain creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The domain name, such as example.com. Must be lowercase. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? domain,

  /// When a domain registered through Appwrite expires, in ISO 8601 format. Empty for a domain registered elsewhere.
  final pulumi.Input<String?>? expiresAt,

  /// Whether Appwrite found the domain delegated to its nameservers when it last checked. Appwrite checks when the domain is added and when its nameservers are updated or verified, and not otherwise, so a change made at the registrar shows here only after appwrite.DomainNameserversVerification or the Console runs a check.
  final pulumi.Input<bool?>? nameserversVerified,

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? organizationId,

  /// Who the domain is registered through: appwrite for a domain bought or transferred through Appwrite. Any other value, including an empty one, means it is registered elsewhere.
  final pulumi.Input<String?>? registrar,

  /// The domain last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appwriteNameservers': ?appwriteNameservers,
      'autoRenewal': ?autoRenewal,
      'createdAt': ?createdAt,
      'domain': ?domain,
      'expiresAt': ?expiresAt,
      'nameserversVerified': ?nameserversVerified,
      'organizationId': ?organizationId,
      'registrar': ?registrar,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appwriteNameservers: pulumi.decodeOptionalInput(
        map['appwriteNameservers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autoRenewal: pulumi.decodeOptionalInput(
        map['autoRenewal'],
        pulumi.decodeBool,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      expiresAt: pulumi.decodeOptionalInput(
        map['expiresAt'],
        pulumi.decodeString,
      ),
      nameserversVerified: pulumi.decodeOptionalInput(
        map['nameserversVerified'],
        pulumi.decodeBool,
      ),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      registrar: pulumi.decodeOptionalInput(
        map['registrar'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
