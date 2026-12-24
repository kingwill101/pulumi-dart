// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scope_scope_configuration_account_filter_exclude.dart';
import 'scope_scope_configuration_account_filter_include.dart';

class const ScopeScopeConfigurationAccountFilter({
  /// Resources to exclude. All other resources of the type are in scope. See `scope_configuration.resource_scope.exclude` Block below.
  final pulumi.Input<ScopeScopeConfigurationAccountFilterExclude?>? exclude,

  /// Resources to include. See `scope_configuration.resource_scope.include` Block below.
  final pulumi.Input<ScopeScopeConfigurationAccountFilterInclude?>? include,

  /// Set to `true` to include all resources of the type.
  final pulumi.Input<bool?>? includeAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclude':
          ?pulumi.Input.mapOptionalInputValue<
            ScopeScopeConfigurationAccountFilterExclude,
            Map<String, dynamic>
          >(exclude, (value) => value.toMap()),
      'include':
          ?pulumi.Input.mapOptionalInputValue<
            ScopeScopeConfigurationAccountFilterInclude,
            Map<String, dynamic>
          >(include, (value) => value.toMap()),
      'includeAll': ?includeAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclude: pulumi.decodeOptionalObjectInput(
        map['exclude'],
        ScopeScopeConfigurationAccountFilterExclude.fromMap,
      ),
      include: pulumi.decodeOptionalObjectInput(
        map['include'],
        ScopeScopeConfigurationAccountFilterInclude.fromMap,
      ),
      includeAll: pulumi.decodeOptionalInput(
        map['includeAll'],
        pulumi.decodeBool,
      ),
    );
  }
}
