// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_opensearch_package_association_package_association_args_doc}
/// The set of arguments for PackageAssociation.
/// {@endtemplate}
/// {@macro pulumi_opensearch_package_association_package_association_args_doc}
class const PackageAssociationArgs({
  /// Name of the domain to associate the package with.
  required final pulumi.Input<String> domainName,

  /// Internal ID of the package to associate with a domain.
  required final pulumi.Input<String> packageId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'packageId': packageId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      packageId: pulumi.decodeInput(map['packageId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
