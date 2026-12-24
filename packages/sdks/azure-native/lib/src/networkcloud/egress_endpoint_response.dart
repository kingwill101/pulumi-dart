// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_dependency_response.dart';

class const EgressEndpointResponse({
  /// The descriptive category name of endpoints accessible by the AKS agent node. For example, azure-resource-management, API server, etc. The platform egress endpoints provided by default will use the category 'default'.
  required final pulumi.Input<String> category,

  /// The list of endpoint dependencies.
  required final pulumi.Input<List<EndpointDependencyResponse>> endpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'endpoints':
          pulumi.Input.mapInputValue<
            List<EndpointDependencyResponse>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointDependencyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      endpoints: pulumi.decodeInput(
        map['endpoints'],
        (value) =>
            pulumi.decodeObjectList(value, EndpointDependencyResponse.fromMap),
      ),
    );
  }
}
