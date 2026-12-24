// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceObservabilityConfiguration({
  /// ARN of the observability configuration that is associated with the service. Specified only when `observabilityEnabled` is `true`.
  final pulumi.Input<String?>? observabilityConfigurationArn,

  /// When `true`, an observability configuration resource is associated with the service.
  required final pulumi.Input<bool> observabilityEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'observabilityConfigurationArn': ?observabilityConfigurationArn,
      'observabilityEnabled': observabilityEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      observabilityConfigurationArn: pulumi.decodeOptionalInput(
        map['observabilityConfigurationArn'],
        pulumi.decodeString,
      ),
      observabilityEnabled: pulumi.decodeInput(
        map['observabilityEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
