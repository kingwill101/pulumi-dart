// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scoped_resource_selector_requirement.dart';

/// A scope selector represents the AND of the selectors represented by the scoped-resource selector requirements.
class const ScopeSelector({
  /// A list of scope selector requirements by scope of the resources.
  final pulumi.Input<List<ScopedResourceSelectorRequirement>?>?
  matchExpressions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchExpressions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScopedResourceSelectorRequirement>,
            List<Map<String, dynamic>>
          >(
            matchExpressions,
            (value) =>
                pulumi.Input.encodeList<
                  ScopedResourceSelectorRequirement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchExpressions: pulumi.decodeOptionalInput(
        map['matchExpressions'],
        (value) => pulumi.decodeObjectList(
          value,
          ScopedResourceSelectorRequirement.fromMap,
        ),
      ),
    );
  }
}
