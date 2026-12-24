// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scope_selector_patch.dart';

/// ResourceQuotaSpec defines the desired hard limits to enforce for Quota.
class const ResourceQuotaSpecPatch({
  /// hard is the set of desired hard limits for each named resource. More info: https://kubernetes.io/docs/concepts/policy/resource-quotas/
  final pulumi.Input<Map<String, String>?>? hard,

  /// scopeSelector is also a collection of filters like scopes that must match each object tracked by a quota but expressed using ScopeSelectorOperator in combination with possible values. For a resource to match, both scopes AND scopeSelector (if specified in spec), must be matched.
  final pulumi.Input<ScopeSelectorPatch?>? scopeSelector,

  /// A collection of filters that must match each object tracked by a quota. If not specified, the quota matches all objects.
  final pulumi.Input<List<String>?>? scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hard': ?hard,
      'scopeSelector':
          ?pulumi.Input.mapOptionalInputValue<
            ScopeSelectorPatch,
            Map<String, dynamic>
          >(scopeSelector, (value) => value.toMap()),
      'scopes': ?scopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hard: pulumi.decodeOptionalInput(
        map['hard'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      scopeSelector: pulumi.decodeOptionalObjectInput(
        map['scopeSelector'],
        ScopeSelectorPatch.fromMap,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
