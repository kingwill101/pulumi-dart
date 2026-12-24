// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'definition_authorization.dart';
import 'definition_eligible_authorization.dart';
import 'definition_plan.dart';

/// {@template pulumi_lighthouse_definition_definition_args_doc}
/// The set of arguments for Definition.
/// {@endtemplate}
/// {@macro pulumi_lighthouse_definition_definition_args_doc}
class const DefinitionArgs({
  /// An `authorization` block as defined below.
  required final pulumi.Input<List<DefinitionAuthorization>> authorizations,

  /// A description of the Lighthouse Definition.
  final pulumi.Input<String?>? description,

  /// An `eligibleAuthorization` block as defined below.
  final pulumi.Input<List<DefinitionEligibleAuthorization>?>?
  eligibleAuthorizations,

  /// A unique UUID/GUID which identifies this lighthouse definition - one will be generated if not specified. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? lighthouseDefinitionId,

  /// The ID of the managing tenant. Changing this forces a new resource to be created.
  required final pulumi.Input<String> managingTenantId,

  /// The name of the Lighthouse Definition. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `plan` block as defined below.
  final pulumi.Input<DefinitionPlan?>? plan,

  /// The ID of the managed subscription. Changing this forces a new resource to be created.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizations':
          pulumi.Input.mapInputValue<
            List<DefinitionAuthorization>,
            List<Map<String, dynamic>>
          >(
            authorizations,
            (value) =>
                pulumi.Input.encodeList<
                  DefinitionAuthorization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'eligibleAuthorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<DefinitionEligibleAuthorization>,
            List<Map<String, dynamic>>
          >(
            eligibleAuthorizations,
            (value) =>
                pulumi.Input.encodeList<
                  DefinitionEligibleAuthorization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lighthouseDefinitionId': ?lighthouseDefinitionId,
      'managingTenantId': managingTenantId,
      'name': ?name,
      'plan':
          ?pulumi.Input.mapOptionalInputValue<
            DefinitionPlan,
            Map<String, dynamic>
          >(plan, (value) => value.toMap()),
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizations: pulumi.decodeInput(
        map['authorizations'],
        (value) =>
            pulumi.decodeObjectList(value, DefinitionAuthorization.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      eligibleAuthorizations: pulumi.decodeOptionalInput(
        map['eligibleAuthorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          DefinitionEligibleAuthorization.fromMap,
        ),
      ),
      lighthouseDefinitionId: pulumi.decodeOptionalInput(
        map['lighthouseDefinitionId'],
        pulumi.decodeString,
      ),
      managingTenantId: pulumi.decodeInput(
        map['managingTenantId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      plan: pulumi.decodeOptionalObjectInput(
        map['plan'],
        DefinitionPlan.fromMap,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
