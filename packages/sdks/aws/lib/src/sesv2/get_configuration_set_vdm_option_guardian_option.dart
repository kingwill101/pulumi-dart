// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConfigurationSetVdmOptionGuardianOption({
  /// Status of your VDM optimized shared delivery.
  required final pulumi.Input<String> optimizedSharedDelivery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'optimizedSharedDelivery': optimizedSharedDelivery,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      optimizedSharedDelivery: pulumi.decodeInput(
        map['optimizedSharedDelivery'],
        pulumi.decodeString,
      ),
    );
  }
}
