// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'method_policy_response.dart';

/// Selects and configures the service controller used by the service. Example: control: environment: servicecontrol.googleapis.com
class const ControlResponse({
  /// The service controller environment to use. If empty, no control plane feature (like quota and billing) will be enabled. The recommended value for most services is servicecontrol.googleapis.com
  required final pulumi.Input<String> environment,

  /// Defines policies applying to the API methods of the service.
  required final pulumi.Input<List<MethodPolicyResponse>> methodPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environment': environment,
      'methodPolicies':
          pulumi.Input.mapInputValue<
            List<MethodPolicyResponse>,
            List<Map<String, dynamic>>
          >(
            methodPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  MethodPolicyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      methodPolicies: pulumi.decodeInput(
        map['methodPolicies'],
        (value) => pulumi.decodeObjectList(value, MethodPolicyResponse.fromMap),
      ),
    );
  }
}
