// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_get_web_app_domain_ownership_identifier_args_doc}
/// Arguments for getWebAppDomainOwnershipIdentifier.
/// {@endtemplate}
/// {@macro pulumi_web_get_web_app_domain_ownership_identifier_args_doc}
class const GetWebAppDomainOwnershipIdentifierArgs({
  /// Name of domain ownership identifier.
  required final pulumi.Input<String> domainOwnershipIdentifierName,

  /// Name of the app.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainOwnershipIdentifierName': domainOwnershipIdentifierName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainOwnershipIdentifierName: pulumi.decodeInput(
        map['domainOwnershipIdentifierName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
