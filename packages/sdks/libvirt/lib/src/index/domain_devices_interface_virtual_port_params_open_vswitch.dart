// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceVirtualPortParamsOpenVSwitch({
  /// Specifies the interface ID for the Open vSwitch virtual port parameters.
  final pulumi.Input<String?>? interfaceId,

  /// Sets the profile ID for the Open vSwitch virtual port parameters.
  final pulumi.Input<String?>? profileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interfaceId': ?interfaceId,
      'profileId': ?profileId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interfaceId: pulumi.decodeOptionalInput(
        map['interfaceId'],
        pulumi.decodeString,
      ),
      profileId: pulumi.decodeOptionalInput(
        map['profileId'],
        pulumi.decodeString,
      ),
    );
  }
}
