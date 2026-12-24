// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of a Site Recovery Manager (SRM) addon
class const AddonSrmPropertiesResponse({
  /// Addon type
  /// Expected value is 'SRM'.
  required final pulumi.Input<String> addonType,

  /// The Site Recovery Manager (SRM) license
  final pulumi.Input<String?>? licenseKey,

  /// The state of the addon provisioning
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonType': addonType,
      'licenseKey': ?licenseKey,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonType: pulumi.decodeInput(map['addonType'], pulumi.decodeString),
      licenseKey: pulumi.decodeOptionalInput(
        map['licenseKey'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
