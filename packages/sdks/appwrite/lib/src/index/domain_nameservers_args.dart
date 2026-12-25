import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_domain_nameservers_domain_nameservers_args_doc}
/// The set of arguments for DomainNameservers.
/// {@endtemplate}
/// {@macro pulumi_index_domain_nameservers_domain_nameservers_args_doc}
class const DomainNameserversArgs({
  /// The ID of a domain registered through Appwrite. Changing this forces a new resource to be created.
  required final pulumi.Input<String> domainId,

  /// The nameservers to delegate the domain to, at most 13. Omit to delegate it to Appwrite's nameservers, which is what lets Appwrite serve its DNS records. Appwrite does not report the nameservers it last set, so a change made outside Terraform is not detected.
  final pulumi.Input<List<String>?>? nameservers,

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainId': domainId,
      'nameservers': ?nameservers,
      'organizationId': ?organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainId: pulumi.decodeInput(map['domainId'], pulumi.decodeString),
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
