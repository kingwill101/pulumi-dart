// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'package_package_source.dart';

/// {@template pulumi_opensearch_package_package_args_doc}
/// The set of arguments for Package.
/// {@endtemplate}
/// {@macro pulumi_opensearch_package_package_args_doc}
class const PackageArgs({
  /// Engine version that the package is compatible with. This argument is required and only valid when `packageType` is `ZIP-PLUGIN`. Format: `OpenSearch_X.Y` or `Elasticsearch_X.Y`, where `X` and `Y` are the major and minor version numbers, respectively.
  final pulumi.Input<String?>? engineVersion,

  /// Description of the package.
  final pulumi.Input<String?>? packageDescription,

  /// Unique name for the package.
  required final pulumi.Input<String> packageName,

  /// Configuration block for the package source options.
  required final pulumi.Input<PackagePackageSource> packageSource,

  /// Type of package. Valid values are `TXT-DICTIONARY`, `ZIP-PLUGIN`, `PACKAGE-LICENSE` and `PACKAGE-CONFIG`.
  required final pulumi.Input<String> packageType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'engineVersion': ?engineVersion,
      'packageDescription': ?packageDescription,
      'packageName': packageName,
      'packageSource':
          pulumi.Input.mapInputValue<
            PackagePackageSource,
            Map<String, dynamic>
          >(packageSource, (value) => value.toMap()),
      'packageType': packageType,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      packageDescription: pulumi.decodeOptionalInput(
        map['packageDescription'],
        pulumi.decodeString,
      ),
      packageName: pulumi.decodeInput(map['packageName'], pulumi.decodeString),
      packageSource: pulumi.decodeObjectInput(
        map['packageSource'],
        PackagePackageSource.fromMap,
      ),
      packageType: pulumi.decodeInput(map['packageType'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
