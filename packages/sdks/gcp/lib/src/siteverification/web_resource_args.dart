// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_resource_site.dart';

/// {@template pulumi_siteverification_web_resource_web_resource_args_doc}
/// The set of arguments for WebResource.
/// {@endtemplate}
/// {@macro pulumi_siteverification_web_resource_web_resource_args_doc}
class const WebResourceArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Container for the address and type of a site for which a verification token will be verified.
  /// Structure is documented below.
  required final pulumi.Input<WebResourceSite> site,

  /// The verification method for the Site Verification system to use to verify
  /// this site or domain.
  /// Possible values are: `ANALYTICS`, `DNS_CNAME`, `DNS_TXT`, `FILE`, `META`, `TAG_MANAGER`.
  required final pulumi.Input<String> verificationMethod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'site': pulumi.Input.mapInputValue<WebResourceSite, Map<String, dynamic>>(
        site,
        (value) => value.toMap(),
      ),
      'verificationMethod': verificationMethod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      site: pulumi.decodeObjectInput(map['site'], WebResourceSite.fromMap),
      verificationMethod: pulumi.decodeInput(
        map['verificationMethod'],
        pulumi.decodeString,
      ),
    );
  }
}
