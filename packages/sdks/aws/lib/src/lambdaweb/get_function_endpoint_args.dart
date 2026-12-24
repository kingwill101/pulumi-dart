// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lambdaweb_get_function_endpoint_get_function_endpoint_args_doc}
/// Arguments for getFunctionEndpoint.
/// {@endtemplate}
/// {@macro pulumi_lambdaweb_get_function_endpoint_get_function_endpoint_args_doc}
class const GetFunctionEndpointArgs({
  /// Name of the endpoint.
  required final pulumi.Input<String> endpointName,

  /// Name of the function the endpoint belongs to.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> functionName,

  /// Region where this resource will be managed. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointName': endpointName,
      'functionName': functionName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointName: pulumi.decodeInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      functionName: pulumi.decodeInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
