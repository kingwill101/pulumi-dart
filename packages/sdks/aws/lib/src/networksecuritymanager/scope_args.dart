// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'scope_scope_configuration.dart';

/// {@template pulumi_networksecuritymanager_scope_scope_args_doc}
/// The set of arguments for Scope.
/// {@endtemplate}
/// {@macro pulumi_networksecuritymanager_scope_scope_args_doc}
class ScopeArgs {
  /// Description of the scope.
  final pulumi.Input<String?>? description;
  /// Whether to publish the scope. When `true`, the scope is saved in the published (`ACTIVE`) state. When `false`, it is saved as a draft (`DRAFT`); for a published scope, the draft is saved on top of the published version. Defaults to `true`.
  final pulumi.Input<bool?>? isPublished;
  /// Name of the scope.
  final pulumi.Input<String?>? name;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// Accounts and resources that are in scope. See `scopeConfiguration` Block below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<ScopeScopeConfiguration> scopeConfiguration;
  /// Specialized type of the scope. Omit to create a standard scope that can be associated with a deployment. A specialized scope can only be used for the purpose its type defines and can't be associated with a deployment. Valid values: `IGW_FIREWALL_SUBNET_CONNECTIVITY_OVERRIDE`, for a scope that selects the subnets of an Internet Gateway Firewall policy's `subnetConnectivityOverride`.
  final pulumi.Input<String?>? specializedScopeType;
  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [ScopeArgs].
  /// [description] Description of the scope.
  /// [isPublished] Whether to publish the scope. When `true`, the scope is saved in the published (`ACTIVE`) state. When `false`, it is saved as a draft (`DRAFT`); for a published scope, the draft is saved on top of the published version. Defaults to `true`.
  /// [name] Name of the scope.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [scopeConfiguration] Accounts and resources that are in scope. See `scopeConfiguration` Block below.
  /// [specializedScopeType] Specialized type of the scope. Omit to create a standard scope that can be associated with a deployment. A specialized scope can only be used for the purpose its type defines and can't be associated with a deployment. Valid values: `IGW_FIREWALL_SUBNET_CONNECTIVITY_OVERRIDE`, for a scope that selects the subnets of an Internet Gateway Firewall policy's `subnetConnectivityOverride`.
  /// [tags] Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  const ScopeArgs({
    this.description,
    this.isPublished,
    this.name,
    this.region,
    required this.scopeConfiguration,
    this.specializedScopeType,
    this.tags,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'isPublished': ?isPublished,
      'name': ?name,
      'region': ?region,
      'scopeConfiguration': pulumi.Input.mapInputValue<ScopeScopeConfiguration, Map<String, dynamic>>(scopeConfiguration, (value) => value.toMap()),
      'specializedScopeType': ?specializedScopeType,
      'tags': ?tags,
    };
  }

  factory ScopeArgs.fromMap(Map<String, dynamic> map) {
    return ScopeArgs(
      description: (() { final guardedValue = map['description']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      isPublished: (() { final guardedValue = map['isPublished']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      scopeConfiguration: pulumi.Input.fromValue(ScopeScopeConfiguration.fromMap((map['scopeConfiguration']! as Map).cast<String, dynamic>())),
      specializedScopeType: (() { final guardedValue = map['specializedScopeType']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
    );
  }
}
