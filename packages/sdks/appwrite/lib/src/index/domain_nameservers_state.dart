import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DomainNameservers resources.
class const DomainNameserversState({
  /// The ID of a domain registered through Appwrite. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? domainId,

  /// The nameservers to delegate the domain to, at most 13. Omit to delegate it to Appwrite's nameservers, which is what lets Appwrite serve its DNS records. Appwrite does not report the nameservers it last set, so a change made outside Terraform is not detected.
  final pulumi.Input<List<String>?>? nameservers,

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainId': ?domainId,
      'nameservers': ?nameservers,
      'organizationId': ?organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainId: pulumi.decodeOptionalInput(
        map['domainId'],
        pulumi.decodeString,
      ),
      nameservers: pulumi.decodeOptionalInput(
        map['nameservers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
