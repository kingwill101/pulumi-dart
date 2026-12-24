// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_static_web_app_custom_domain_static_web_app_custom_domain_args_doc}
/// The set of arguments for StaticWebAppCustomDomain.
/// {@endtemplate}
/// {@macro pulumi_appservice_static_web_app_custom_domain_static_web_app_custom_domain_args_doc}
class const StaticWebAppCustomDomainArgs({
  /// The Domain Name which should be associated with this Static Site. Changing this forces a new Static Site Custom Domain to be created.
  required final pulumi.Input<String> domainName,

  /// The ID of the Static Site. Changing this forces a new Static Site Custom Domain to be created.
  required final pulumi.Input<String> staticWebAppId,

  /// One of `cname-delegation` or `dns-txt-token`. Changing this forces a new Static Site Custom Domain to be created.
  ///
  /// &gt; **Note:** Apex domains must use `dns-txt-token` validation.
  ///
  /// &gt; **Note:** Validation using `dns-txt-token` is performed asynchronously and Terraform does not wait for the validation process to be successful before marking the resource as created successfully. Please ensure that the appropriate TXT record is created using the `validationToken` value for this to complete out of band.
  required final pulumi.Input<String> validationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'staticWebAppId': staticWebAppId,
      'validationType': validationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      staticWebAppId: pulumi.decodeInput(
        map['staticWebAppId'],
        pulumi.decodeString,
      ),
      validationType: pulumi.decodeInput(
        map['validationType'],
        pulumi.decodeString,
      ),
    );
  }
}
