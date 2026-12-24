// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_reference_properties.dart';

/// {@template pulumi_edge_site_reference_args_doc}
/// The set of arguments for SiteReference.
/// {@endtemplate}
/// {@macro pulumi_edge_site_reference_args_doc}
class const SiteReferenceArgs({
  /// The name of the Context.
  required final pulumi.Input<String> contextName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<SiteReferenceProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the SiteReference
  final pulumi.Input<String?>? siteReferenceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contextName': contextName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SiteReferenceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'siteReferenceName': ?siteReferenceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contextName: pulumi.decodeInput(map['contextName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        SiteReferenceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteReferenceName: pulumi.decodeOptionalInput(
        map['siteReferenceName'],
        pulumi.decodeString,
      ),
    );
  }
}
