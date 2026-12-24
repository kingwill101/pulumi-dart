// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationSetVdmOptionsGuardianOptions({
  /// Status of your VDM optimized shared delivery. Valid values: `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? optimizedSharedDelivery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'optimizedSharedDelivery': ?optimizedSharedDelivery,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      optimizedSharedDelivery: pulumi.decodeOptionalInput(
        map['optimizedSharedDelivery'],
        pulumi.decodeString,
      ),
    );
  }
}
