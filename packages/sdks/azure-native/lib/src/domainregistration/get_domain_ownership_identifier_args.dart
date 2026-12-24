// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_domainregistration_get_domain_ownership_identifier_args_doc}
/// Arguments for getDomainOwnershipIdentifier.
/// {@endtemplate}
/// {@macro pulumi_domainregistration_get_domain_ownership_identifier_args_doc}
class const GetDomainOwnershipIdentifierArgs({
  /// Name of domain.
  required final pulumi.Input<String> domainName,

  /// Name of identifier.
  required final pulumi.Input<String> name,

  /// Name of the resource group to which the resource belongs.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
