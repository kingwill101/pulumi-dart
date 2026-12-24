// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_patch_baselines_baseline_identity.dart';
import 'get_patch_baselines_filter.dart';

/// Result data returned by getPatchBaselines.
class const GetPatchBaselinesResult({
  /// List of baseline identities. See `baselineIdentities` below.
  final List<GetPatchBaselinesBaselineIdentity>? baselineIdentities,
  final bool? defaultBaselines,
  final List<GetPatchBaselinesFilter>? filters,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baselineIdentities': ?switch (baselineIdentities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPatchBaselinesBaselineIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'defaultBaselines': ?defaultBaselines,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPatchBaselinesFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baselineIdentities: pulumi.decodeOptional(
        map['baselineIdentities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPatchBaselinesBaselineIdentity.fromMap,
        ),
      ),
      defaultBaselines: pulumi.decodeOptional(
        map['defaultBaselines'],
        pulumi.decodeBool,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetPatchBaselinesFilter.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
