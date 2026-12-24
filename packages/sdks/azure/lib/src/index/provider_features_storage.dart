// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesStorage({
  final pulumi.Input<bool?>? dataPlaneAvailable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataPlaneAvailable': ?dataPlaneAvailable};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPlaneAvailable: pulumi.decodeOptionalInput(
        map['dataPlaneAvailable'],
        pulumi.decodeBool,
      ),
    );
  }
}
