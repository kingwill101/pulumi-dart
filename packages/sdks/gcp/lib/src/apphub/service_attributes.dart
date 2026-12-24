// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_attributes_business_owner.dart';
import 'service_attributes_criticality.dart';
import 'service_attributes_developer_owner.dart';
import 'service_attributes_environment.dart';
import 'service_attributes_operator_owner.dart';

class const ServiceAttributes({
  /// Business team that ensures user needs are met and value is delivered
  /// Structure is documented below.
  final pulumi.Input<List<ServiceAttributesBusinessOwner>?>? businessOwners,

  /// Criticality of the Application, Service, or Workload
  /// Structure is documented below.
  final pulumi.Input<ServiceAttributesCriticality?>? criticality,

  /// Developer team that owns development and coding.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceAttributesDeveloperOwner>?>? developerOwners,

  /// Environment of the Application, Service, or Workload
  /// Structure is documented below.
  final pulumi.Input<ServiceAttributesEnvironment?>? environment,

  /// Operator team that ensures runtime and operations.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceAttributesOperatorOwner>?>? operatorOwners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'businessOwners':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceAttributesBusinessOwner>,
            List<Map<String, dynamic>>
          >(
            businessOwners,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceAttributesBusinessOwner,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'criticality':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAttributesCriticality,
            Map<String, dynamic>
          >(criticality, (value) => value.toMap()),
      'developerOwners':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceAttributesDeveloperOwner>,
            List<Map<String, dynamic>>
          >(
            developerOwners,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceAttributesDeveloperOwner,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environment':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAttributesEnvironment,
            Map<String, dynamic>
          >(environment, (value) => value.toMap()),
      'operatorOwners':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceAttributesOperatorOwner>,
            List<Map<String, dynamic>>
          >(
            operatorOwners,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceAttributesOperatorOwner,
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
          ServiceAttributesBusinessOwner.fromMap,
        ),
      ),
      criticality: pulumi.decodeOptionalObjectInput(
        map['criticality'],
        ServiceAttributesCriticality.fromMap,
      ),
      developerOwners: pulumi.decodeOptionalInput(
        map['developerOwners'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceAttributesDeveloperOwner.fromMap,
        ),
      ),
      environment: pulumi.decodeOptionalObjectInput(
        map['environment'],
        ServiceAttributesEnvironment.fromMap,
      ),
      operatorOwners: pulumi.decodeOptionalInput(
        map['operatorOwners'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceAttributesOperatorOwner.fromMap,
        ),
      ),
    );
  }
}
