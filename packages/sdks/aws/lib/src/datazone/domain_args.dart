// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_single_sign_on.dart';
import 'domain_timeouts.dart';

/// {@template pulumi_datazone_domain_domain_args_doc}
/// The set of arguments for Domain.
/// {@endtemplate}
/// {@macro pulumi_datazone_domain_domain_args_doc}
class const DomainArgs({
  /// Description of the Domain.
  final pulumi.Input<String?>? description,

  /// ARN of the role used by DataZone to configure the Domain.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> domainExecutionRole,

  /// Version of the Domain. Valid values are `V1` and `V2`. Defaults to `V1`.
  final pulumi.Input<String?>? domainVersion,

  /// ARN of the KMS key used to encrypt the Amazon DataZone domain, metadata and reporting data.
  final pulumi.Input<String?>? kmsKeyIdentifier,

  /// Name of the Domain.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the service role used by DataZone. Required when `domainVersion` is set to `V2`.
  final pulumi.Input<String?>? serviceRole,

  /// Single sign on options, used to [enable AWS IAM Identity Center](https://docs.aws.amazon.com/datazone/latest/userguide/enable-IAM-identity-center-for-datazone.html) for DataZone.
  final pulumi.Input<DomainSingleSignOn?>? singleSignOn,

  /// Whether to skip the deletion check for the Domain.
  final pulumi.Input<bool?>? skipDeletionCheck,
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<DomainTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'domainExecutionRole': domainExecutionRole,
      'domainVersion': ?domainVersion,
      'kmsKeyIdentifier': ?kmsKeyIdentifier,
      'name': ?name,
      'region': ?region,
      'serviceRole': ?serviceRole,
      'singleSignOn':
          ?pulumi.Input.mapOptionalInputValue<
            DomainSingleSignOn,
            Map<String, dynamic>
          >(singleSignOn, (value) => value.toMap()),
      'skipDeletionCheck': ?skipDeletionCheck,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DomainTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      domainExecutionRole: pulumi.decodeInput(
        map['domainExecutionRole'],
        pulumi.decodeString,
      ),
      domainVersion: pulumi.decodeOptionalInput(
        map['domainVersion'],
        pulumi.decodeString,
      ),
      kmsKeyIdentifier: pulumi.decodeOptionalInput(
        map['kmsKeyIdentifier'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceRole: pulumi.decodeOptionalInput(
        map['serviceRole'],
        pulumi.decodeString,
      ),
      singleSignOn: pulumi.decodeOptionalObjectInput(
        map['singleSignOn'],
        DomainSingleSignOn.fromMap,
      ),
      skipDeletionCheck: pulumi.decodeOptionalInput(
        map['skipDeletionCheck'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DomainTimeouts.fromMap,
      ),
    );
  }
}
