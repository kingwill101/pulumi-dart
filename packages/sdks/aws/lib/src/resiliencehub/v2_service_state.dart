// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_service_associated_system.dart';
import 'v2_service_permission_model.dart';

/// Input properties used for looking up and filtering V2Service resources.
class const V2ServiceState({
  /// ARN of the service.
  final pulumi.Input<String?>? arn,

  /// Systems to associate with the service. See `associatedSystem` Block below.
  final pulumi.Input<List<V2ServiceAssociatedSystem>?>? associatedSystems,

  /// Dependency discovery. Valid values: `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? dependencyDiscovery,

  /// Description of the service.
  final pulumi.Input<String?>? description,

  /// KMS key ARN.
  final pulumi.Input<String?>? kmsKeyId,

  /// Name of the service. Changing this value requires creating a new resource.
  final pulumi.Input<String?>? name,

  /// Permission model for resource discovery. See `permissionModel` Block below.
  final pulumi.Input<V2ServicePermissionModel?>? permissionModel,

  /// ARN of the resilience policy to associate with this service.
  final pulumi.Input<String?>? policyArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of AWS regions where the service operates.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<String>?>? regions,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'associatedSystems':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2ServiceAssociatedSystem>,
            List<Map<String, dynamic>>
          >(
            associatedSystems,
            (value) =>
                pulumi.Input.encodeList<
                  V2ServiceAssociatedSystem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dependencyDiscovery': ?dependencyDiscovery,
      'description': ?description,
      'kmsKeyId': ?kmsKeyId,
      'name': ?name,
      'permissionModel':
          ?pulumi.Input.mapOptionalInputValue<
            V2ServicePermissionModel,
            Map<String, dynamic>
          >(permissionModel, (value) => value.toMap()),
      'policyArn': ?policyArn,
      'region': ?region,
      'regions': ?regions,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      associatedSystems: pulumi.decodeOptionalInput(
        map['associatedSystems'],
        (value) =>
            pulumi.decodeObjectList(value, V2ServiceAssociatedSystem.fromMap),
      ),
      dependencyDiscovery: pulumi.decodeOptionalInput(
        map['dependencyDiscovery'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permissionModel: pulumi.decodeOptionalObjectInput(
        map['permissionModel'],
        V2ServicePermissionModel.fromMap,
      ),
      policyArn: pulumi.decodeOptionalInput(
        map['policyArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
