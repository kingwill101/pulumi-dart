// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_timeouts.dart';

/// Input properties used for looking up and filtering Organization resources.
class const OrganizationState({
  /// ARN of the Organization.
  final pulumi.Input<String?>? arn,

  /// Date and time (RFC3339) at which the organization became active.
  final pulumi.Input<String?>? completedDate,

  /// Default mail domain for the organization.
  final pulumi.Input<String?>? defaultMailDomain,

  /// Whether to delete the AWS Directory Service directory associated with the organization on destroy. To update this value after creation, run `pulumi up` before running `terraform destroy`. Defaults to `false`.
  final pulumi.Input<bool?>? deleteDirectory,

  /// Whether to delete the IAM Identity Center application associated with the organization on destroy. To update this value after creation, run `pulumi up` before running `terraform destroy`. Defaults to `false`.
  final pulumi.Input<bool?>? deleteIdentityCenterApplication,

  /// ID of an existing directory to associate with the organization. Changing this creates a new resource.
  final pulumi.Input<String?>? directoryId,

  /// Type of the associated directory.
  final pulumi.Input<String?>? directoryType,

  /// Whether to enable interoperability between WorkMail and Microsoft Exchange. Changing this creates a new resource.
  final pulumi.Input<bool?>? interoperabilityEnabled,

  /// ARN of a customer-managed KMS key to encrypt the organization's data. If omitted, AWS managed keys are used. Changing this creates a new resource.
  final pulumi.Input<String?>? kmsKeyArn,

  /// User ID of the migration admin if migration is enabled.
  final pulumi.Input<String?>? migrationAdmin,

  /// Alias for the organization. Must be unique globally. Changing this creates a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? organizationAlias,

  /// ID of the WorkMail Organization.
  final pulumi.Input<String?>? organizationId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// State of the organization.
  final pulumi.Input<String?>? state,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<OrganizationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'completedDate': ?completedDate,
      'defaultMailDomain': ?defaultMailDomain,
      'deleteDirectory': ?deleteDirectory,
      'deleteIdentityCenterApplication': ?deleteIdentityCenterApplication,
      'directoryId': ?directoryId,
      'directoryType': ?directoryType,
      'interoperabilityEnabled': ?interoperabilityEnabled,
      'kmsKeyArn': ?kmsKeyArn,
      'migrationAdmin': ?migrationAdmin,
      'organizationAlias': ?organizationAlias,
      'organizationId': ?organizationId,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      completedDate: pulumi.decodeOptionalInput(
        map['completedDate'],
        pulumi.decodeString,
      ),
      defaultMailDomain: pulumi.decodeOptionalInput(
        map['defaultMailDomain'],
        pulumi.decodeString,
      ),
      deleteDirectory: pulumi.decodeOptionalInput(
        map['deleteDirectory'],
        pulumi.decodeBool,
      ),
      deleteIdentityCenterApplication: pulumi.decodeOptionalInput(
        map['deleteIdentityCenterApplication'],
        pulumi.decodeBool,
      ),
      directoryId: pulumi.decodeOptionalInput(
        map['directoryId'],
        pulumi.decodeString,
      ),
      directoryType: pulumi.decodeOptionalInput(
        map['directoryType'],
        pulumi.decodeString,
      ),
      interoperabilityEnabled: pulumi.decodeOptionalInput(
        map['interoperabilityEnabled'],
        pulumi.decodeBool,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      migrationAdmin: pulumi.decodeOptionalInput(
        map['migrationAdmin'],
        pulumi.decodeString,
      ),
      organizationAlias: pulumi.decodeOptionalInput(
        map['organizationAlias'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        OrganizationTimeouts.fromMap,
      ),
    );
  }
}
