// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_launch_paths_summary.dart';

/// Result data returned by getLaunchPaths.
class const GetLaunchPathsResult({
  final String? acceptLanguage,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? productId,
  final String? region,

  /// Block with information about the launch path. See details below.
  final List<GetLaunchPathsSummary>? summaries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptLanguage': ?acceptLanguage,
      'id': ?id,
      'productId': ?productId,
      'region': ?region,
      'summaries': ?switch (summaries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetLaunchPathsSummary, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptLanguage: pulumi.decodeOptional(
        map['acceptLanguage'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      productId: pulumi.decodeOptional(map['productId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      summaries: pulumi.decodeOptional(
        map['summaries'],
        (value) =>
            pulumi.decodeObjectList(value, GetLaunchPathsSummary.fromMap),
      ),
    );
  }
}
