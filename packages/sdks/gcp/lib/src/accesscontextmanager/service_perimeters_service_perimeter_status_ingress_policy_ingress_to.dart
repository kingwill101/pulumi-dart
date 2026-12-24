// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_perimeters_service_perimeter_status_ingress_policy_ingress_to_operation.dart';

class const ServicePerimetersServicePerimeterStatusIngressPolicyIngressTo({
  /// A list of `ApiOperations` the sources specified in corresponding `IngressFrom`
  /// are allowed to perform in this `ServicePerimeter`.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      ServicePerimetersServicePerimeterStatusIngressPolicyIngressToOperation
    >?
  >?
  operations,

  /// A list of resources protected by this `ServicePerimeter`, in the form
  /// `projects/{project_number}`, `folders/{folder_number}`, or
  /// `organizations/{organization_number}`,
  /// that are allowed to be accessed by sources defined in the
  /// corresponding `IngressFrom`. A request matches if it contains
  /// a resource in this list. If `*` is specified for resources,
  /// then this `IngressTo` rule will authorize access to all
  /// resources inside the perimeter, provided that the request
  /// also matches the `operations` field.
  final pulumi.Input<List<String>?>? resources,

  /// A list of IAM roles that represent the set of operations that the sources
  /// specified in the corresponding `IngressFrom`
  /// are allowed to perform.
  final pulumi.Input<List<String>?>? roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ServicePerimetersServicePerimeterStatusIngressPolicyIngressToOperation
            >,
            List<Map<String, dynamic>>
          >(
            operations,
            (value) =>
                pulumi.Input.encodeList<
                  ServicePerimetersServicePerimeterStatusIngressPolicyIngressToOperation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resources': ?resources,
      'roles': ?roles,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operations: pulumi.decodeOptionalInput(
        map['operations'],
        (value) => pulumi.decodeObjectList(
          value,
          ServicePerimetersServicePerimeterStatusIngressPolicyIngressToOperation
              .fromMap,
        ),
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
