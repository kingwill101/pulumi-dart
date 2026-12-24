// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridconnectivity_service_configuration_args_doc}
/// The set of arguments for ServiceConfiguration.
/// {@endtemplate}
/// {@macro pulumi_hybridconnectivity_service_configuration_args_doc}
class const ServiceConfigurationArgs({
  /// The endpoint name.
  required final pulumi.Input<String> endpointName,

  /// The port on which service is enabled.
  final pulumi.Input<double?>? port,

  /// The resource Id of the connectivity endpoint (optional).
  final pulumi.Input<String?>? resourceId,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,

  /// The service name.
  final pulumi.Input<String?>? serviceConfigurationName,

  /// Name of the service.
  required final pulumi.Input<dynamic> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointName': endpointName,
      'port': ?port,
      'resourceId': ?resourceId,
      'resourceUri': resourceUri,
      'serviceConfigurationName': ?serviceConfigurationName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointName: pulumi.decodeInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      serviceConfigurationName: pulumi.decodeOptionalInput(
        map['serviceConfigurationName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], (value) => value),
    );
  }
}
