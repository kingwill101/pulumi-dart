// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_connection_details_response.dart';

class const ControllerConnectionDetailsResponse({
  /// Base class for types that supply values used to connect to container orchestrators
  final pulumi.Input<KubernetesConnectionDetailsResponse?>?
  orchestratorSpecificConnectionDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'orchestratorSpecificConnectionDetails':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesConnectionDetailsResponse,
            Map<String, dynamic>
          >(orchestratorSpecificConnectionDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      orchestratorSpecificConnectionDetails: pulumi.decodeOptionalObjectInput(
        map['orchestratorSpecificConnectionDetails'],
        KubernetesConnectionDetailsResponse.fromMap,
      ),
    );
  }
}
