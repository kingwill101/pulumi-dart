// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_v2_service_associated_system.dart';
import 'get_v2_service_permission_model.dart';

/// Result data returned by getV2Service.
class const GetV2ServiceResult({
  final String? arn,

  /// Systems associated with the service. See `associatedSystem` Block below.
  final List<GetV2ServiceAssociatedSystem>? associatedSystems,

  /// Description of the service.
  final String? description,

  /// KMS key ARN.
  final String? kmsKeyId,

  /// Name of the service.
  final String? name,

  /// Permission model configuration. See `permissionModel` Block below.
  final List<GetV2ServicePermissionModel>? permissionModels,

  /// ARN of the associated resilience policy.
  final String? policyArn,
  final String? region,

  /// List of AWS regions where the service operates.
  final List<String>? regions,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'associatedSystems': ?switch (associatedSystems) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetV2ServiceAssociatedSystem,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'kmsKeyId': ?kmsKeyId,
      'name': ?name,
      'permissionModels': ?switch (permissionModels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetV2ServicePermissionModel,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'policyArn': ?policyArn,
      'region': ?region,
      'regions': ?regions,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      associatedSystems: pulumi.decodeOptional(
        map['associatedSystems'],
        (value) => pulumi.decodeObjectList(
          value,
          GetV2ServiceAssociatedSystem.fromMap,
        ),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      permissionModels: pulumi.decodeOptional(
        map['permissionModels'],
        (value) =>
            pulumi.decodeObjectList(value, GetV2ServicePermissionModel.fromMap),
      ),
      policyArn: pulumi.decodeOptional(map['policyArn'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      regions: pulumi.decodeOptional(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
