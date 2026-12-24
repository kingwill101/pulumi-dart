// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'method_selector_response.dart';

/// Identification for an API Operation.
class const ApiOperationResponse({
  /// API methods or permissions to allow. Method or permission must belong to the service specified by `service_name` field. A single MethodSelector entry with `*` specified for the `method` field will allow all methods AND permissions for the service specified in `service_name`.
  required final pulumi.Input<List<MethodSelectorResponse>> methodSelectors,

  /// The name of the API whose methods or permissions the IngressPolicy or EgressPolicy want to allow. A single ApiOperation with `service_name` field set to `*` will allow all methods AND permissions for all services.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'methodSelectors':
          pulumi.Input.mapInputValue<
            List<MethodSelectorResponse>,
            List<Map<String, dynamic>>
          >(
            methodSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  MethodSelectorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      methodSelectors: pulumi.decodeInput(
        map['methodSelectors'],
        (value) =>
            pulumi.decodeObjectList(value, MethodSelectorResponse.fromMap),
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
