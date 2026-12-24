// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scoped_resource_selector_requirement_patch.dart';

/// A scope selector represents the AND of the selectors represented by the scoped-resource selector requirements.
class const ScopeSelectorPatch({
  /// A list of scope selector requirements by scope of the resources.
  final pulumi.Input<List<ScopedResourceSelectorRequirementPatch>?>?
  matchExpressions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchExpressions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScopedResourceSelectorRequirementPatch>,
            List<Map<String, dynamic>>
          >(
            matchExpressions,
            (value) =>
                pulumi.Input.encodeList<
                  ScopedResourceSelectorRequirementPatch,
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
          ScopedResourceSelectorRequirementPatch.fromMap,
        ),
      ),
    );
  }
}
