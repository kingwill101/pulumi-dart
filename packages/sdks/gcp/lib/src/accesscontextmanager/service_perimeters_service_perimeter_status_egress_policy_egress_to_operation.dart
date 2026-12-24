// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_perimeters_service_perimeter_status_egress_policy_egress_to_operation_method_selector.dart';

class const ServicePerimetersServicePerimeterStatusEgressPolicyEgressToOperation({
  /// API methods or permissions to allow. Method or permission must belong
  /// to the service specified by `serviceName` field. A single MethodSelector
  /// entry with `*` specified for the `method` field will allow all methods
  /// AND permissions for the service specified in `serviceName`.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      ServicePerimetersServicePerimeterStatusEgressPolicyEgressToOperationMethodSelector
    >?
  >?
  methodSelectors,

  /// The name of the API whose methods or permissions the `IngressPolicy` or
  /// `EgressPolicy` want to allow. A single `ApiOperation` with serviceName
  /// field set to `*` will allow all methods AND permissions for all services.
  final pulumi.Input<String?>? serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'methodSelectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ServicePerimetersServicePerimeterStatusEgressPolicyEgressToOperationMethodSelector
            >,
            List<Map<String, dynamic>>
          >(
            methodSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  ServicePerimetersServicePerimeterStatusEgressPolicyEgressToOperationMethodSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceName': ?serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      methodSelectors: pulumi.decodeOptionalInput(
        map['methodSelectors'],
        (value) => pulumi.decodeObjectList(
          value,
          ServicePerimetersServicePerimeterStatusEgressPolicyEgressToOperationMethodSelector
              .fromMap,
        ),
      ),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
    );
  }
}
