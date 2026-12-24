// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering StaticSiteCustomDomain resources.
class const StaticSiteCustomDomainState({
  /// The Domain Name which should be associated with this Static Site. Changing this forces a new Static Site Custom Domain to be created.
  final pulumi.Input<String?>? domainName,

  /// The ID of the Static Site. Changing this forces a new Static Site Custom Domain to be created.
  final pulumi.Input<String?>? staticSiteId,

  /// Token to be used with `dns-txt-token` validation.
  final pulumi.Input<String?>? validationToken,

  /// One of `cname-delegation` or `dns-txt-token`. Changing this forces a new Static Site Custom Domain to be created.
  final pulumi.Input<String?>? validationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': ?domainName,
      'staticSiteId': ?staticSiteId,
      'validationToken': ?validationToken,
      'validationType': ?validationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      staticSiteId: pulumi.decodeOptionalInput(
        map['staticSiteId'],
        pulumi.decodeString,
      ),
      validationToken: pulumi.decodeOptionalInput(
        map['validationToken'],
        pulumi.decodeString,
      ),
      validationType: pulumi.decodeOptionalInput(
        map['validationType'],
        pulumi.decodeString,
      ),
    );
  }
}
