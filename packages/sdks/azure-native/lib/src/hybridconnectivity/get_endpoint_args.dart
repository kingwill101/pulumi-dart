// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridconnectivity_get_endpoint_args_doc}
/// Arguments for getEndpoint.
/// {@endtemplate}
/// {@macro pulumi_hybridconnectivity_get_endpoint_args_doc}
class const GetEndpointArgs({
  /// The endpoint name.
  required final pulumi.Input<String> endpointName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointName': endpointName,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointName: pulumi.decodeInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
