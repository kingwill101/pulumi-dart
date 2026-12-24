// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Disk Details.
class const OSDetailsResponse({
  /// The OS Major Version.
  final pulumi.Input<String?>? oSMajorVersion,

  /// The OS Minor Version.
  final pulumi.Input<String?>? oSMinorVersion,

  /// The OS Version.
  final pulumi.Input<String?>? oSVersion,

  /// The OSEdition.
  final pulumi.Input<String?>? osEdition,

  /// VM Disk details.
  final pulumi.Input<String?>? osType,

  /// Product type.
  final pulumi.Input<String?>? productType,

  /// The OS name selected by user.
  final pulumi.Input<String?>? userSelectedOSName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oSMajorVersion': ?oSMajorVersion,
      'oSMinorVersion': ?oSMinorVersion,
      'oSVersion': ?oSVersion,
      'osEdition': ?osEdition,
      'osType': ?osType,
      'productType': ?productType,
      'userSelectedOSName': ?userSelectedOSName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oSMajorVersion: pulumi.decodeOptionalInput(
        map['oSMajorVersion'],
        pulumi.decodeString,
      ),
      oSMinorVersion: pulumi.decodeOptionalInput(
        map['oSMinorVersion'],
        pulumi.decodeString,
      ),
      oSVersion: pulumi.decodeOptionalInput(
        map['oSVersion'],
        pulumi.decodeString,
      ),
      osEdition: pulumi.decodeOptionalInput(
        map['osEdition'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      productType: pulumi.decodeOptionalInput(
        map['productType'],
        pulumi.decodeString,
      ),
      userSelectedOSName: pulumi.decodeOptionalInput(
        map['userSelectedOSName'],
        pulumi.decodeString,
      ),
    );
  }
}
