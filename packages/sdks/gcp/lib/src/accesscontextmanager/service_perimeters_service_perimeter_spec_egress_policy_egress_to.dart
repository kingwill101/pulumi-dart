// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_perimeters_service_perimeter_spec_egress_policy_egress_to_operation.dart';

class const ServicePerimetersServicePerimeterSpecEgressPolicyEgressTo({
  /// A list of external resources that are allowed to be accessed. A request
  /// matches if it contains an external resource in this list (Example:
  /// s3://bucket/path). Currently '*' is not allowed.
  final pulumi.Input<List<String>?>? externalResources,

  /// A list of `ApiOperations` that this egress rule applies to. A request matches
  /// if it contains an operation/service in this list.
  /// Structure is documented below.
  final pulumi.Input<
    List<ServicePerimetersServicePerimeterSpecEgressPolicyEgressToOperation>?
  >?
  operations,

  /// A list of resources, in the form `projects/{project_number}`,
  /// `folders/{folder_number}`, or `organizations/{organization_number}`,
  /// that match this to stanza. A request matches
  /// if it contains a resource in this list. If * is specified for resources,
  /// then this `EgressTo` rule will authorize access to all resources outside
  /// the perimeter.
  final pulumi.Input<List<String>?>? resources,

  /// A list of IAM roles that represent the set of operations that the sources
  /// specified in the corresponding `EgressFrom`
  /// are allowed to perform.
  final pulumi.Input<List<String>?>? roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalResources': ?externalResources,
      'operations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ServicePerimetersServicePerimeterSpecEgressPolicyEgressToOperation
            >,
            List<Map<String, dynamic>>
          >(
            operations,
            (value) =>
                pulumi.Input.encodeList<
                  ServicePerimetersServicePerimeterSpecEgressPolicyEgressToOperation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resources': ?resources,
      'roles': ?roles,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalResources: pulumi.decodeOptionalInput(
        map['externalResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      operations: pulumi.decodeOptionalInput(
        map['operations'],
        (value) => pulumi.decodeObjectList(
          value,
          ServicePerimetersServicePerimeterSpecEgressPolicyEgressToOperation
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
