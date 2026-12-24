// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scope_scope_configuration_resource_scope_exclude.dart';
import 'scope_scope_configuration_resource_scope_include.dart';

class const ScopeScopeConfigurationResourceScope({
  /// Resources to exclude. All other resources of the type are in scope. See `scope_configuration.resource_scope.exclude` Block below.
  final pulumi.Input<ScopeScopeConfigurationResourceScopeExclude?>? exclude,

  /// Resources to include. See `scope_configuration.resource_scope.include` Block below.
  final pulumi.Input<ScopeScopeConfigurationResourceScopeInclude?>? include,

  /// Set to `true` to include all resources of the type.
  final pulumi.Input<bool?>? includeAll,

  /// Resource type. Valid values: `AWS::ApiGateway::Stage`, `AWS::CloudFront::Distribution`, `AWS::EC2::EIP`, `AWS::EC2::Subnet`, `AWS::EC2::VPC`, `AWS::ElasticLoadBalancing::LoadBalancer`, `AWS::ElasticLoadBalancingV2::LoadBalancer::application`.
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclude':
          ?pulumi.Input.mapOptionalInputValue<
            ScopeScopeConfigurationResourceScopeExclude,
            Map<String, dynamic>
          >(exclude, (value) => value.toMap()),
      'include':
          ?pulumi.Input.mapOptionalInputValue<
            ScopeScopeConfigurationResourceScopeInclude,
            Map<String, dynamic>
          >(include, (value) => value.toMap()),
      'includeAll': ?includeAll,
      'resourceType': resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclude: pulumi.decodeOptionalObjectInput(
        map['exclude'],
        ScopeScopeConfigurationResourceScopeExclude.fromMap,
      ),
      include: pulumi.decodeOptionalObjectInput(
        map['include'],
        ScopeScopeConfigurationResourceScopeInclude.fromMap,
      ),
      includeAll: pulumi.decodeOptionalInput(
        map['includeAll'],
        pulumi.decodeBool,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
