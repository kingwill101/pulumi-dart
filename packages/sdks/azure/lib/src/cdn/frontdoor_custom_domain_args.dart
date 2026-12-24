// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_custom_domain_tls.dart';

/// {@template pulumi_cdn_frontdoor_custom_domain_frontdoor_custom_domain_args_doc}
/// The set of arguments for FrontdoorCustomDomain.
/// {@endtemplate}
/// {@macro pulumi_cdn_frontdoor_custom_domain_frontdoor_custom_domain_args_doc}
class const FrontdoorCustomDomainArgs({
  /// The ID of the Front Door Profile. Changing this forces a new resource to be created.
  required final pulumi.Input<String> cdnFrontdoorProfileId,

  /// The ID of the Azure DNS Zone which should be used for this Front Door Custom Domain.
  ///
  /// &gt; **Note:** If you are using Azure to host your [DNS domains](https://learn.microsoft.com/azure/dns/dns-overview), you must delegate the domain provider's domain name system (DNS) to an Azure DNS Zone. For more information, see [Delegate a domain to Azure DNS](https://learn.microsoft.com/azure/dns/dns-delegate-domain-azure-dns). Otherwise, if you're using your own domain provider to handle your DNS, you must validate the Front Door Custom Domain by creating the DNS TXT records manually.
  ///
  /// &lt;!-- * `preValidatedCdnFrontdoorCustomDomainId` - (Optional) The resource ID of the pre-validated Front Door Custom Domain. This domain type is used when you wish to onboard a validated Azure service domain, and then configure the Azure service behind an Azure Front Door.
  ///
  /// &gt; **Note:** Currently `preValidatedCdnFrontdoorCustomDomainId` only supports domains validated by Static Web App. --&gt;
  final pulumi.Input<String?>? dnsZoneId,

  /// The host name of the domain. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The `hostName` field must be the FQDN of your domain (e.g. `contoso.fabrikam.com`).
  required final pulumi.Input<String> hostName,

  /// The name which should be used for this Front Door Custom Domain. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `name` must be between 2 and 260 characters in length, must begin with a letter or number, end with a letter or number, and contain only letters, numbers, and hyphens.
  final pulumi.Input<String?>? name,

  /// A `tls` block as defined below.
  required final pulumi.Input<FrontdoorCustomDomainTls> tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnFrontdoorProfileId': cdnFrontdoorProfileId,
      'dnsZoneId': ?dnsZoneId,
      'hostName': hostName,
      'name': ?name,
      'tls':
          pulumi.Input.mapInputValue<
            FrontdoorCustomDomainTls,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnFrontdoorProfileId: pulumi.decodeInput(
        map['cdnFrontdoorProfileId'],
        pulumi.decodeString,
      ),
      dnsZoneId: pulumi.decodeOptionalInput(
        map['dnsZoneId'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tls: pulumi.decodeObjectInput(
        map['tls'],
        FrontdoorCustomDomainTls.fromMap,
      ),
    );
  }
}
