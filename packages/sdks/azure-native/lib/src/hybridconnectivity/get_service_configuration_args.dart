// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridconnectivity_get_service_configuration_args_doc}
/// Arguments for getServiceConfiguration.
/// {@endtemplate}
/// {@macro pulumi_hybridconnectivity_get_service_configuration_args_doc}
class const GetServiceConfigurationArgs({
  /// The endpoint name.
  required final pulumi.Input<String> endpointName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,

  /// The service name.
  required final pulumi.Input<String> serviceConfigurationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointName': endpointName,
      'resourceUri': resourceUri,
      'serviceConfigurationName': serviceConfigurationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointName: pulumi.decodeInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      serviceConfigurationName: pulumi.decodeInput(
        map['serviceConfigurationName'],
        pulumi.decodeString,
      ),
    );
  }
}
