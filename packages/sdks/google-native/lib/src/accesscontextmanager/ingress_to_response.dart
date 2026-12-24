// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_operation_response.dart';

/// Defines the conditions under which an IngressPolicy matches a request. Conditions are based on information about the ApiOperation intended to be performed on the target resource of the request. The request must satisfy what is defined in `operations` AND `resources` in order to match.
class const IngressToResponse({
  /// A list of ApiOperations allowed to be performed by the sources specified in corresponding IngressFrom in this ServicePerimeter.
  required final pulumi.Input<List<ApiOperationResponse>> operations,

  /// A list of resources, currently only projects in the form `projects/`, protected by this ServicePerimeter that are allowed to be accessed by sources defined in the corresponding IngressFrom. If a single `*` is specified, then access to all resources inside the perimeter are allowed.
  required final pulumi.Input<List<String>> resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operations':
          pulumi.Input.mapInputValue<
            List<ApiOperationResponse>,
            List<Map<String, dynamic>>
          >(
            operations,
            (value) =>
                pulumi.Input.encodeList<
                  ApiOperationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resources': resources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operations: pulumi.decodeInput(
        map['operations'],
        (value) => pulumi.decodeObjectList(value, ApiOperationResponse.fromMap),
      ),
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
