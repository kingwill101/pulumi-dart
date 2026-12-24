// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_edge_get_site_reference_args_doc}
/// Arguments for getSiteReference.
/// {@endtemplate}
/// {@macro pulumi_edge_get_site_reference_args_doc}
class const GetSiteReferenceArgs({
  /// The name of the Context.
  required final pulumi.Input<String> contextName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the SiteReference
  required final pulumi.Input<String> siteReferenceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contextName': contextName,
      'resourceGroupName': resourceGroupName,
      'siteReferenceName': siteReferenceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contextName: pulumi.decodeInput(map['contextName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteReferenceName: pulumi.decodeInput(
        map['siteReferenceName'],
        pulumi.decodeString,
      ),
    );
  }
}
