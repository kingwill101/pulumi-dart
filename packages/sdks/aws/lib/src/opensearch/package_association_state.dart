// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PackageAssociation resources.
class const PackageAssociationState({
  /// Name of the domain to associate the package with.
  final pulumi.Input<String?>? domainName,

  /// Internal ID of the package to associate with a domain.
  final pulumi.Input<String?>? packageId,

  /// Reference path for the package.
  final pulumi.Input<String?>? referencePath,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': ?domainName,
      'packageId': ?packageId,
      'referencePath': ?referencePath,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      packageId: pulumi.decodeOptionalInput(
        map['packageId'],
        pulumi.decodeString,
      ),
      referencePath: pulumi.decodeOptionalInput(
        map['referencePath'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
