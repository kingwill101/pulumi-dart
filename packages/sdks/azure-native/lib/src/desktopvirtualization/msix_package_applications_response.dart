// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Schema for MSIX Package Application properties.
class const MsixPackageApplicationsResponse({
  /// Package Application Id, found in appxmanifest.xml.
  final pulumi.Input<String?>? appId,

  /// Used to activate Package Application. Consists of Package Name and ApplicationID. Found in appxmanifest.xml.
  final pulumi.Input<String?>? appUserModelID,

  /// Description of Package Application.
  final pulumi.Input<String?>? description,

  /// User friendly name.
  final pulumi.Input<String?>? friendlyName,

  /// User friendly name.
  final pulumi.Input<String?>? iconImageName,

  /// the icon a 64 bit string as a byte array.
  final pulumi.Input<String?>? rawIcon,

  /// the icon a 64 bit string as a byte array.
  final pulumi.Input<String?>? rawPng,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'appUserModelID': ?appUserModelID,
      'description': ?description,
      'friendlyName': ?friendlyName,
      'iconImageName': ?iconImageName,
      'rawIcon': ?rawIcon,
      'rawPng': ?rawPng,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      appUserModelID: pulumi.decodeOptionalInput(
        map['appUserModelID'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      iconImageName: pulumi.decodeOptionalInput(
        map['iconImageName'],
        pulumi.decodeString,
      ),
      rawIcon: pulumi.decodeOptionalInput(map['rawIcon'], pulumi.decodeString),
      rawPng: pulumi.decodeOptionalInput(map['rawPng'], pulumi.decodeString),
    );
  }
}
