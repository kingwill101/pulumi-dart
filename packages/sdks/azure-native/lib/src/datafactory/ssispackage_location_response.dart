// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssisaccess_credential_response.dart';
import 'ssischild_package_response.dart';

/// SSIS package location.
class const SSISPackageLocationResponse({
  /// The package access credential.
  final pulumi.Input<SSISAccessCredentialResponse?>? accessCredential,

  /// The embedded child package list.
  final pulumi.Input<List<SSISChildPackageResponse>?>? childPackages,

  /// The configuration file access credential.
  final pulumi.Input<SSISAccessCredentialResponse?>?
  configurationAccessCredential,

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
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessCredential':
          ?pulumi.Input.mapOptionalInputValue<
            SSISAccessCredentialResponse,
            Map<String, dynamic>
          >(accessCredential, (value) => value.toMap()),
      'childPackages':
          ?pulumi.Input.mapOptionalInputValue<
            List<SSISChildPackageResponse>,
            List<Map<String, dynamic>>
          >(
            childPackages,
            (value) =>
                pulumi.Input.encodeList<
                  SSISChildPackageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configurationAccessCredential':
          ?pulumi.Input.mapOptionalInputValue<
            SSISAccessCredentialResponse,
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
        SSISAccessCredentialResponse.fromMap,
      ),
      childPackages: pulumi.decodeOptionalInput(
        map['childPackages'],
        (value) =>
            pulumi.decodeObjectList(value, SSISChildPackageResponse.fromMap),
      ),
      configurationAccessCredential: pulumi.decodeOptionalObjectInput(
        map['configurationAccessCredential'],
        SSISAccessCredentialResponse.fromMap,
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
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
