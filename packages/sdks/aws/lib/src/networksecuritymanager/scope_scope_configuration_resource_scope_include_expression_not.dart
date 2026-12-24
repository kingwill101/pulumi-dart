// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scope_scope_configuration_resource_scope_include_expression_not_alb_config.dart';

class const ScopeScopeConfigurationResourceScopeIncludeExpressionNot({
  /// Application Load Balancer properties to match. See `albConfig` Block below.
  final pulumi.Input<
    ScopeScopeConfigurationResourceScopeIncludeExpressionNotAlbConfig?
  >?
  albConfig,

  /// Map of tags that a resource must have. An empty map matches every resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'albConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ScopeScopeConfigurationResourceScopeIncludeExpressionNotAlbConfig,
            Map<String, dynamic>
          >(albConfig, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      albConfig: pulumi.decodeOptionalObjectInput(
        map['albConfig'],
        ScopeScopeConfigurationResourceScopeIncludeExpressionNotAlbConfig
            .fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
