// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_subnet_configuration_response.dart';

/// Information regarding how the gateway should integrate with backend systems.
class const BackendConfigurationResponse({
  /// The default hostname of the data-plane gateway to which requests can be sent.
  final pulumi.Input<BackendSubnetConfigurationResponse?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            BackendSubnetConfigurationResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        BackendSubnetConfigurationResponse.fromMap,
      ),
    );
  }
}
