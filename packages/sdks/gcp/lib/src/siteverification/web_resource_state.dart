// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_resource_site.dart';

/// Input properties used for looking up and filtering WebResource resources.
class const WebResourceState({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The email addresses of all direct, verified owners of this exact property. Indirect owners —
  /// for example verified owners of the containing domain—are not included in this list.
  final pulumi.Input<List<String>?>? owners,

  /// Container for the address and type of a site for which a verification token will be verified.
  /// Structure is documented below.
  final pulumi.Input<WebResourceSite?>? site,

  /// The verification method for the Site Verification system to use to verify
  /// this site or domain.
  /// Possible values are: `ANALYTICS`, `DNS_CNAME`, `DNS_TXT`, `FILE`, `META`, `TAG_MANAGER`.
  final pulumi.Input<String?>? verificationMethod,

  /// The string used to identify this web resource.
  final pulumi.Input<String?>? webResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'owners': ?owners,
      'site':
          ?pulumi.Input.mapOptionalInputValue<
            WebResourceSite,
            Map<String, dynamic>
          >(site, (value) => value.toMap()),
      'verificationMethod': ?verificationMethod,
      'webResourceId': ?webResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      owners: pulumi.decodeOptionalInput(
        map['owners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      site: pulumi.decodeOptionalObjectInput(
        map['site'],
        WebResourceSite.fromMap,
      ),
      verificationMethod: pulumi.decodeOptionalInput(
        map['verificationMethod'],
        pulumi.decodeString,
      ),
      webResourceId: pulumi.decodeOptionalInput(
        map['webResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
