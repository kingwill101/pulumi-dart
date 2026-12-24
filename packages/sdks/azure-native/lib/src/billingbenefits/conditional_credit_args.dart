import 'package:pulumi/pulumi.dart' as pulumi;

import 'contributor_conditional_credit_properties.dart';
import 'managed_service_identity.dart';
import 'plan.dart';
import 'primary_conditional_credit_properties.dart';
import 'sku.dart';

/// {@template pulumi_billingbenefits_conditional_credit_args_doc}
/// The set of arguments for ConditionalCredit.
/// {@endtemplate}
/// {@macro pulumi_billingbenefits_conditional_credit_args_doc}
class const ConditionalCreditArgs({
  /// Name of the conditional credit
  final pulumi.Input<String?>? conditionalCreditName,

  /// Managed service identity (system assigned and/or user assigned identities)
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type. E.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  final pulumi.Input<String?>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The fully qualified resource ID of the resource that manages this resource. Indicates if this resource is managed by another Azure resource. If this is present, complete mode deployment will not delete the resource if it is removed from the template since it is managed by another resource.
  final pulumi.Input<String?>? managedBy,

  /// Plan for the resource.
  final pulumi.Input<Plan?>? plan,

  /// Conditional credit properties
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource model definition representing SKU
  final pulumi.Input<Sku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  /// Typed view of [properties].
  pulumi.Output<ConditionalCreditArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<ConditionalCreditArgsPropertiesUnion?>(
            input,
            (value) => value == null
                ? null
                : ConditionalCreditArgsPropertiesUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionalCreditName': ?conditionalCreditName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kind': ?kind,
      'location': ?location,
      'managedBy': ?managedBy,
      'plan': ?pulumi.Input.mapOptionalInputValue<Plan, Map<String, dynamic>>(
        plan,
        (value) => value.toMap(),
      ),
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionalCreditName: pulumi.decodeOptionalInput(
        map['conditionalCreditName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedBy: pulumi.decodeOptionalInput(
        map['managedBy'],
        pulumi.decodeString,
      ),
      plan: pulumi.decodeOptionalObjectInput(map['plan'], Plan.fromMap),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'entityType' wire property.
sealed class ConditionalCreditArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ConditionalCreditArgsPropertiesUnion item => item,
    ContributorConditionalCreditProperties item =>
      ConditionalCreditArgsPropertiesUnionAsContributorConditionalCreditProperties(
        item,
      ),
    PrimaryConditionalCreditProperties item =>
      ConditionalCreditArgsPropertiesUnionAsPrimaryConditionalCreditProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ConditionalCreditArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ConditionalCreditArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['entityType']) {
    'Contributor' =>
      ConditionalCreditArgsPropertiesUnionAsContributorConditionalCreditProperties(
        ContributorConditionalCreditProperties.fromMap(map),
      ),
    'Primary' =>
      ConditionalCreditArgsPropertiesUnionAsPrimaryConditionalCreditProperties(
        PrimaryConditionalCreditProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ConditionalCreditArgsPropertiesUnion discriminator',
    ),
  };
}

final class const ConditionalCreditArgsPropertiesUnionAsContributorConditionalCreditProperties(
  final ContributorConditionalCreditProperties value,
) extends ConditionalCreditArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'entityType': 'Contributor',
    ...value.toMap(),
  };
}

final class const ConditionalCreditArgsPropertiesUnionAsPrimaryConditionalCreditProperties(
  final PrimaryConditionalCreditProperties value,
) extends ConditionalCreditArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'entityType': 'Primary', ...value.toMap()};
}
