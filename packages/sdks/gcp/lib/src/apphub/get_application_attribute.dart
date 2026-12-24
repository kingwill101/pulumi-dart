// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_attribute_business_owner.dart';
import 'get_application_attribute_criticality.dart';
import 'get_application_attribute_developer_owner.dart';
import 'get_application_attribute_environment.dart';
import 'get_application_attribute_operator_owner.dart';

class const GetApplicationAttribute({
  /// Optional. Business team that ensures user needs are met and value is delivered
  required final pulumi.Input<List<GetApplicationAttributeBusinessOwner>>
  businessOwners,

  /// Criticality of the Application, Service, or Workload
  required final pulumi.Input<List<GetApplicationAttributeCriticality>>
  criticalities,

  /// Optional. Developer team that owns development and coding.
  required final pulumi.Input<List<GetApplicationAttributeDeveloperOwner>>
  developerOwners,

  /// Environment of the Application, Service, or Workload
  required final pulumi.Input<List<GetApplicationAttributeEnvironment>>
  environments,

  /// Optional. Operator team that ensures runtime and operations.
  required final pulumi.Input<List<GetApplicationAttributeOperatorOwner>>
  operatorOwners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'businessOwners':
          pulumi.Input.mapInputValue<
            List<GetApplicationAttributeBusinessOwner>,
            List<Map<String, dynamic>>
          >(
            businessOwners,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationAttributeBusinessOwner,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'criticalities':
          pulumi.Input.mapInputValue<
            List<GetApplicationAttributeCriticality>,
            List<Map<String, dynamic>>
          >(
            criticalities,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationAttributeCriticality,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'developerOwners':
          pulumi.Input.mapInputValue<
            List<GetApplicationAttributeDeveloperOwner>,
            List<Map<String, dynamic>>
          >(
            developerOwners,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationAttributeDeveloperOwner,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environments':
          pulumi.Input.mapInputValue<
            List<GetApplicationAttributeEnvironment>,
            List<Map<String, dynamic>>
          >(
            environments,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationAttributeEnvironment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operatorOwners':
          pulumi.Input.mapInputValue<
            List<GetApplicationAttributeOperatorOwner>,
            List<Map<String, dynamic>>
          >(
            operatorOwners,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationAttributeOperatorOwner,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      businessOwners: pulumi.decodeInput(
        map['businessOwners'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationAttributeBusinessOwner.fromMap,
        ),
      ),
      criticalities: pulumi.decodeInput(
        map['criticalities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationAttributeCriticality.fromMap,
        ),
      ),
      developerOwners: pulumi.decodeInput(
        map['developerOwners'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationAttributeDeveloperOwner.fromMap,
        ),
      ),
      environments: pulumi.decodeInput(
        map['environments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationAttributeEnvironment.fromMap,
        ),
      ),
      operatorOwners: pulumi.decodeInput(
        map['operatorOwners'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationAttributeOperatorOwner.fromMap,
        ),
      ),
    );
  }
}
