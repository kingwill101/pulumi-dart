// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'method_policy.dart';

/// Selects and configures the service controller used by the service. Example: control: environment: servicecontrol.googleapis.com
class const Control({
  /// The service controller environment to use. If empty, no control plane feature (like quota and billing) will be enabled. The recommended value for most services is servicecontrol.googleapis.com
  final pulumi.Input<String?>? environment,

  /// Defines policies applying to the API methods of the service.
  final pulumi.Input<List<MethodPolicy>?>? methodPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environment': ?environment,
      'methodPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<MethodPolicy>,
            List<Map<String, dynamic>>
          >(
            methodPolicies,
            (value) =>
                pulumi.Input.encodeList<MethodPolicy, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        pulumi.decodeString,
      ),
      methodPolicies: pulumi.decodeOptionalInput(
        map['methodPolicies'],
        (value) => pulumi.decodeObjectList(value, MethodPolicy.fromMap),
      ),
    );
  }
}
