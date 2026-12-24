// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridconnectivity_list_endpoint_managed_proxy_details_args_doc}
/// Arguments for listEndpointManagedProxyDetails.
/// {@endtemplate}
/// {@macro pulumi_hybridconnectivity_list_endpoint_managed_proxy_details_args_doc}
class const ListEndpointManagedProxyDetailsArgs({
  /// The endpoint name.
  required final pulumi.Input<String> endpointName,

  /// The target host name.
  final pulumi.Input<String?>? hostname,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,

  /// The name of the service.
  required final pulumi.Input<String> service,

  /// The name of the service. It is an optional property, if not provided, service configuration tokens issue code would be by passed.
  final pulumi.Input<dynamic>? serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointName': endpointName,
      'hostname': ?hostname,
      'resourceUri': resourceUri,
      'service': service,
      'serviceName': ?serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointName: pulumi.decodeInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        (value) => value,
      ),
    );
  }
}
