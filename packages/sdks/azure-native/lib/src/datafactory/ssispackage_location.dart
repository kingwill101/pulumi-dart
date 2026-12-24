// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssisaccess_credential.dart';
import 'ssischild_package.dart';

/// SSIS package location.
class const SSISPackageLocation({
  /// The package access credential.
  final pulumi.Input<SSISAccessCredential?>? accessCredential,

  /// The embedded child package list.
  final pulumi.Input<List<SSISChildPackage>?>? childPackages,

  /// The configuration file access credential.
  final pulumi.Input<SSISAccessCredential?>? configurationAccessCredential,

  /// The configuration file of the package execution. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? configurationPath,

  /// The embedded package content. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? packageContent,

  /// The embedded package last modified date.
  final pulumi.Input<String?>? packageLastModifiedDate,

  /// The package name.
  final pulumi.Input<String?>? packageName,

  /// Password of the package.
  final pulumi.Input<dynamic>? packagePassword,

  /// The SSIS package path. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? packagePath,

  /// The type of SSIS package location.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessCredential':
          ?pulumi.Input.mapOptionalInputValue<
            SSISAccessCredential,
            Map<String, dynamic>
          >(accessCredential, (value) => value.toMap()),
      'childPackages':
          ?pulumi.Input.mapOptionalInputValue<
            List<SSISChildPackage>,
            List<Map<String, dynamic>>
          >(
            childPackages,
            (value) =>
                pulumi.Input.encodeList<SSISChildPackage, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'configurationAccessCredential':
          ?pulumi.Input.mapOptionalInputValue<
            SSISAccessCredential,
            Map<String, dynamic>
          >(configurationAccessCredential, (value) => value.toMap()),
      'configurationPath': ?configurationPath,
      'packageContent': ?packageContent,
      'packageLastModifiedDate': ?packageLastModifiedDate,
      'packageName': ?packageName,
      'packagePassword': ?packagePassword,
      'packagePath': ?packagePath,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessCredential: pulumi.decodeOptionalObjectInput(
        map['accessCredential'],
        SSISAccessCredential.fromMap,
      ),
      childPackages: pulumi.decodeOptionalInput(
        map['childPackages'],
        (value) => pulumi.decodeObjectList(value, SSISChildPackage.fromMap),
      ),
      configurationAccessCredential: pulumi.decodeOptionalObjectInput(
        map['configurationAccessCredential'],
        SSISAccessCredential.fromMap,
      ),
      configurationPath: pulumi.decodeOptionalInput(
        map['configurationPath'],
        (value) => value,
      ),
      packageContent: pulumi.decodeOptionalInput(
        map['packageContent'],
        (value) => value,
      ),
      packageLastModifiedDate: pulumi.decodeOptionalInput(
        map['packageLastModifiedDate'],
        pulumi.decodeString,
      ),
      packageName: pulumi.decodeOptionalInput(
        map['packageName'],
        pulumi.decodeString,
      ),
      packagePassword: pulumi.decodeOptionalInput(
        map['packagePassword'],
        (value) => value,
      ),
      packagePath: pulumi.decodeOptionalInput(
        map['packagePath'],
        (value) => value,
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
