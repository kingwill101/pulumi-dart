// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_static_site_custom_domain_static_site_custom_domain_args_doc}
/// The set of arguments for StaticSiteCustomDomain.
/// {@endtemplate}
/// {@macro pulumi_appservice_static_site_custom_domain_static_site_custom_domain_args_doc}
class const StaticSiteCustomDomainArgs({
  /// The Domain Name which should be associated with this Static Site. Changing this forces a new Static Site Custom Domain to be created.
  required final pulumi.Input<String> domainName,

  /// The ID of the Static Site. Changing this forces a new Static Site Custom Domain to be created.
  required final pulumi.Input<String> staticSiteId,

  /// One of `cname-delegation` or `dns-txt-token`. Changing this forces a new Static Site Custom Domain to be created.
  final pulumi.Input<String?>? validationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'staticSiteId': staticSiteId,
      'validationType': ?validationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      staticSiteId: pulumi.decodeInput(
        map['staticSiteId'],
        pulumi.decodeString,
      ),
      validationType: pulumi.decodeOptionalInput(
        map['validationType'],
        pulumi.decodeString,
      ),
    );
  }
}
