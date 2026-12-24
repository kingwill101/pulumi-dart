// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RuntimeEnvironmentPackage resources.
class const RuntimeEnvironmentPackageState({
  /// The ID of the Automation Runtime Environment in which to create this package. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? automationRuntimeEnvironmentId,

  /// The HTTPS URI of the package content. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? contentUri,

  /// The version of the package content. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The `contentVersion` must be a version string with 2 to 4 segments (e.g. `1.0`, `1.0.0`, or `1.0.0.0`).
  final pulumi.Input<String?>? contentVersion,

  /// Whether this is a default package.
  final pulumi.Input<bool?>? default_,

  /// The hash algorithm used to hash the content. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The argument `hashAlgorithm` is required when `hashValue` is specified.
  final pulumi.Input<String?>? hashAlgorithm,

  /// The hash value of the content. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The argument `hashValue` is required when `hashAlgorithm` is specified.
  final pulumi.Input<String?>? hashValue,

  /// The name of the package. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The size of the package in bytes.
  final pulumi.Input<int?>? sizeInBytes,

  /// The version of the package as reported by the platform.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationRuntimeEnvironmentId': ?automationRuntimeEnvironmentId,
      'contentUri': ?contentUri,
      'contentVersion': ?contentVersion,
      'default': ?default_,
      'hashAlgorithm': ?hashAlgorithm,
      'hashValue': ?hashValue,
      'name': ?name,
      'sizeInBytes': ?sizeInBytes,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationRuntimeEnvironmentId: pulumi.decodeOptionalInput(
        map['automationRuntimeEnvironmentId'],
        pulumi.decodeString,
      ),
      contentUri: pulumi.decodeOptionalInput(
        map['contentUri'],
        pulumi.decodeString,
      ),
      contentVersion: pulumi.decodeOptionalInput(
        map['contentVersion'],
        pulumi.decodeString,
      ),
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeBool),
      hashAlgorithm: pulumi.decodeOptionalInput(
        map['hashAlgorithm'],
        pulumi.decodeString,
      ),
      hashValue: pulumi.decodeOptionalInput(
        map['hashValue'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sizeInBytes: pulumi.decodeOptionalInput(
        map['sizeInBytes'],
        pulumi.decodeInt,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
