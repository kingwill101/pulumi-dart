// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'package_package_source.dart';

/// Input properties used for looking up and filtering Package resources.
class const PackageState({
  /// Current version of the package.
  final pulumi.Input<String?>? availablePackageVersion,

  /// Engine version that the package is compatible with. This argument is required and only valid when `packageType` is `ZIP-PLUGIN`. Format: `OpenSearch_X.Y` or `Elasticsearch_X.Y`, where `X` and `Y` are the major and minor version numbers, respectively.
  final pulumi.Input<String?>? engineVersion,

  /// Description of the package.
  final pulumi.Input<String?>? packageDescription,

  /// ID of the package.
  final pulumi.Input<String?>? packageId,

  /// Unique name for the package.
  final pulumi.Input<String?>? packageName,

  /// Configuration block for the package source options.
  final pulumi.Input<PackagePackageSource?>? packageSource,

  /// Type of package. Valid values are `TXT-DICTIONARY`, `ZIP-PLUGIN`, `PACKAGE-LICENSE` and `PACKAGE-CONFIG`.
  final pulumi.Input<String?>? packageType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availablePackageVersion': ?availablePackageVersion,
      'engineVersion': ?engineVersion,
      'packageDescription': ?packageDescription,
      'packageId': ?packageId,
      'packageName': ?packageName,
      'packageSource':
          ?pulumi.Input.mapOptionalInputValue<
            PackagePackageSource,
            Map<String, dynamic>
          >(packageSource, (value) => value.toMap()),
      'packageType': ?packageType,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availablePackageVersion: pulumi.decodeOptionalInput(
        map['availablePackageVersion'],
        pulumi.decodeString,
      ),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      packageDescription: pulumi.decodeOptionalInput(
        map['packageDescription'],
        pulumi.decodeString,
      ),
      packageId: pulumi.decodeOptionalInput(
        map['packageId'],
        pulumi.decodeString,
      ),
      packageName: pulumi.decodeOptionalInput(
        map['packageName'],
        pulumi.decodeString,
      ),
      packageSource: pulumi.decodeOptionalObjectInput(
        map['packageSource'],
        PackagePackageSource.fromMap,
      ),
      packageType: pulumi.decodeOptionalInput(
        map['packageType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
