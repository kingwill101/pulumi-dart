// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_timeouts.dart';

/// {@template pulumi_workmail_organization_organization_args_doc}
/// The set of arguments for Organization.
/// {@endtemplate}
/// {@macro pulumi_workmail_organization_organization_args_doc}
class const OrganizationArgs({
  /// Whether to delete the AWS Directory Service directory associated with the organization on destroy. To update this value after creation, run `pulumi up` before running `terraform destroy`. Defaults to `false`.
  final pulumi.Input<bool?>? deleteDirectory,

  /// Whether to delete the IAM Identity Center application associated with the organization on destroy. To update this value after creation, run `pulumi up` before running `terraform destroy`. Defaults to `false`.
  final pulumi.Input<bool?>? deleteIdentityCenterApplication,

  /// ID of an existing directory to associate with the organization. Changing this creates a new resource.
  final pulumi.Input<String?>? directoryId,

  /// Whether to enable interoperability between WorkMail and Microsoft Exchange. Changing this creates a new resource.
  final pulumi.Input<bool?>? interoperabilityEnabled,

  /// ARN of a customer-managed KMS key to encrypt the organization's data. If omitted, AWS managed keys are used. Changing this creates a new resource.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Alias for the organization. Must be unique globally. Changing this creates a new resource.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> organizationAlias,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<OrganizationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteDirectory': ?deleteDirectory,
      'deleteIdentityCenterApplication': ?deleteIdentityCenterApplication,
      'directoryId': ?directoryId,
      'interoperabilityEnabled': ?interoperabilityEnabled,
      'kmsKeyArn': ?kmsKeyArn,
      'organizationAlias': organizationAlias,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      interoperabilityEnabled: pulumi.decodeOptionalInput(
        map['interoperabilityEnabled'],
        pulumi.decodeBool,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      organizationAlias: pulumi.decodeInput(
        map['organizationAlias'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        OrganizationTimeouts.fromMap,
      ),
    );
  }
}
