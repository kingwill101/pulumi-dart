// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workload_attributes_business_owner.dart';
import 'workload_attributes_criticality.dart';
import 'workload_attributes_developer_owner.dart';
import 'workload_attributes_environment.dart';
import 'workload_attributes_operator_owner.dart';

class const WorkloadAttributes({
  /// Business team that ensures user needs are met and value is delivered
  /// Structure is documented below.
  final pulumi.Input<List<WorkloadAttributesBusinessOwner>?>? businessOwners,

  /// Criticality of the Application, Service, or Workload
  /// Structure is documented below.
  final pulumi.Input<WorkloadAttributesCriticality?>? criticality,

  /// Developer team that owns development and coding.
  /// Structure is documented below.
  final pulumi.Input<List<WorkloadAttributesDeveloperOwner>?>? developerOwners,

  /// Environment of the Application, Service, or Workload
  /// Structure is documented below.
  final pulumi.Input<WorkloadAttributesEnvironment?>? environment,

  /// Operator team that ensures runtime and operations.
  /// Structure is documented below.
  final pulumi.Input<List<WorkloadAttributesOperatorOwner>?>? operatorOwners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'businessOwners':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkloadAttributesBusinessOwner>,
            List<Map<String, dynamic>>
          >(
            businessOwners,
            (value) =>
                pulumi.Input.encodeList<
                  WorkloadAttributesBusinessOwner,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'criticality':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadAttributesCriticality,
            Map<String, dynamic>
          >(criticality, (value) => value.toMap()),
      'developerOwners':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkloadAttributesDeveloperOwner>,
            List<Map<String, dynamic>>
          >(
            developerOwners,
            (value) =>
                pulumi.Input.encodeList<
                  WorkloadAttributesDeveloperOwner,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environment':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadAttributesEnvironment,
            Map<String, dynamic>
          >(environment, (value) => value.toMap()),
      'operatorOwners':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkloadAttributesOperatorOwner>,
            List<Map<String, dynamic>>
          >(
            operatorOwners,
            (value) =>
                pulumi.Input.encodeList<
                  WorkloadAttributesOperatorOwner,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      businessOwners: pulumi.decodeOptionalInput(
        map['businessOwners'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkloadAttributesBusinessOwner.fromMap,
        ),
      ),
      criticality: pulumi.decodeOptionalObjectInput(
        map['criticality'],
        WorkloadAttributesCriticality.fromMap,
      ),
      developerOwners: pulumi.decodeOptionalInput(
        map['developerOwners'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkloadAttributesDeveloperOwner.fromMap,
        ),
      ),
      environment: pulumi.decodeOptionalObjectInput(
        map['environment'],
        WorkloadAttributesEnvironment.fromMap,
      ),
      operatorOwners: pulumi.decodeOptionalInput(
        map['operatorOwners'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkloadAttributesOperatorOwner.fromMap,
        ),
      ),
    );
  }
}
