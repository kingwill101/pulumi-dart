// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceVirtualPortParamsMidoNet({
  /// Sets the interface ID for the MidoNet virtual port parameters.
  final pulumi.Input<String?>? interfaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'interfaceId': ?interfaceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interfaceId: pulumi.decodeOptionalInput(
        map['interfaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
