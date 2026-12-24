// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scope_scope_configuration_resource_scope_include_expression.dart';

class const ScopeScopeConfigurationResourceScopeInclude({
  /// Set of resource ARNs.
  final pulumi.Input<List<String>?>? explicitArns,

  /// Expression that matches resources. See `expression` Block below.
  final pulumi.Input<ScopeScopeConfigurationResourceScopeIncludeExpression?>?
  expression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'explicitArns': ?explicitArns,
      'expression':
          ?pulumi.Input.mapOptionalInputValue<
            ScopeScopeConfigurationResourceScopeIncludeExpression,
            Map<String, dynamic>
          >(expression, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      explicitArns: pulumi.decodeOptionalInput(
        map['explicitArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      expression: pulumi.decodeOptionalObjectInput(
        map['expression'],
        ScopeScopeConfigurationResourceScopeIncludeExpression.fromMap,
      ),
    );
  }
}
