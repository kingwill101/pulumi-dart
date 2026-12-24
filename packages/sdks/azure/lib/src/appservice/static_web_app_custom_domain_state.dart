// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering StaticWebAppCustomDomain resources.
class const StaticWebAppCustomDomainState({
  /// The Domain Name which should be associated with this Static Site. Changing this forces a new Static Site Custom Domain to be created.
  final pulumi.Input<String?>? domainName,

  /// The ID of the Static Site. Changing this forces a new Static Site Custom Domain to be created.
  final pulumi.Input<String?>? staticWebAppId,

  /// Token to be used with `dns-txt-token` validation.
  final pulumi.Input<String?>? validationToken,

  /// One of `cname-delegation` or `dns-txt-token`. Changing this forces a new Static Site Custom Domain to be created.
  ///
  /// &gt; **Note:** Apex domains must use `dns-txt-token` validation.
  ///
  /// &gt; **Note:** Validation using `dns-txt-token` is performed asynchronously and Terraform does not wait for the validation process to be successful before marking the resource as created successfully. Please ensure that the appropriate TXT record is created using the `validationToken` value for this to complete out of band.
  final pulumi.Input<String?>? validationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': ?domainName,
      'staticWebAppId': ?staticWebAppId,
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
      staticWebAppId: pulumi.decodeOptionalInput(
        map['staticWebAppId'],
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
