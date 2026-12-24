// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_domainregistration_domain_ownership_identifier_args_doc}
/// The set of arguments for DomainOwnershipIdentifier.
/// {@endtemplate}
/// {@macro pulumi_domainregistration_domain_ownership_identifier_args_doc}
class const DomainOwnershipIdentifierArgs({
  /// Name of domain.
  required final pulumi.Input<String> domainName,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of identifier.
  final pulumi.Input<String?>? name,

  /// Ownership Id.
  final pulumi.Input<String?>? ownershipId,

  /// Name of the resource group to which the resource belongs.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'kind': ?kind,
      'name': ?name,
      'ownershipId': ?ownershipId,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownershipId: pulumi.decodeOptionalInput(
        map['ownershipId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
