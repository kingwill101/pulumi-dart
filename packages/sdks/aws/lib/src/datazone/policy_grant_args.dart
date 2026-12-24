// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_grant_detail.dart';
import 'policy_grant_principal.dart';

/// {@template pulumi_datazone_policy_grant_policy_grant_args_doc}
/// The set of arguments for PolicyGrant.
/// {@endtemplate}
/// {@macro pulumi_datazone_policy_grant_policy_grant_args_doc}
class const PolicyGrantArgs({
  /// Policy grant detail. Exactly one sub-block must be specified. See `detail` Block below.
  required final pulumi.Input<PolicyGrantDetail> detail,

  /// Identifier of the domain where the policy grant is created.
  required final pulumi.Input<String> domainIdentifier,

  /// Identifier of the entity to which the policy grant applies.
  required final pulumi.Input<String> entityIdentifier,

  /// Type of entity to which the policy grant applies. Valid values: `ASSET_TYPE`, `DOMAIN_UNIT`, `ENVIRONMENT_BLUEPRINT_CONFIGURATION`, `ENVIRONMENT_PROFILE`.
  required final pulumi.Input<String> entityType,

  /// Type of the managed policy. Valid values: `ADD_TO_PROJECT_MEMBER_POOL`, `CREATE_ASSET_TYPE`, `CREATE_DOMAIN_UNIT`, `CREATE_ENVIRONMENT`, `CREATE_ENVIRONMENT_FROM_BLUEPRINT`, `CREATE_ENVIRONMENT_PROFILE`, `CREATE_FORM_TYPE`, `CREATE_GLOSSARY`, `CREATE_PROJECT`, `CREATE_PROJECT_FROM_PROJECT_PROFILE`, `DELEGATE_CREATE_ENVIRONMENT_PROFILE`, `OVERRIDE_DOMAIN_UNIT_OWNERS`, `OVERRIDE_PROJECT_OWNERS`, `USE_ASSET_TYPE`.
  required final pulumi.Input<String> policyType,

  /// Principal to which the policy grant applies. Exactly one sub-block must be specified. See `principal` Block below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<PolicyGrantPrincipal> principal,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detail':
          pulumi.Input.mapInputValue<PolicyGrantDetail, Map<String, dynamic>>(
            detail,
            (value) => value.toMap(),
          ),
      'domainIdentifier': domainIdentifier,
      'entityIdentifier': entityIdentifier,
      'entityType': entityType,
      'policyType': policyType,
      'principal':
          pulumi.Input.mapInputValue<
            PolicyGrantPrincipal,
            Map<String, dynamic>
          >(principal, (value) => value.toMap()),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detail: pulumi.decodeObjectInput(
        map['detail'],
        PolicyGrantDetail.fromMap,
      ),
      domainIdentifier: pulumi.decodeInput(
        map['domainIdentifier'],
        pulumi.decodeString,
      ),
      entityIdentifier: pulumi.decodeInput(
        map['entityIdentifier'],
        pulumi.decodeString,
      ),
      entityType: pulumi.decodeInput(map['entityType'], pulumi.decodeString),
      policyType: pulumi.decodeInput(map['policyType'], pulumi.decodeString),
      principal: pulumi.decodeObjectInput(
        map['principal'],
        PolicyGrantPrincipal.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
