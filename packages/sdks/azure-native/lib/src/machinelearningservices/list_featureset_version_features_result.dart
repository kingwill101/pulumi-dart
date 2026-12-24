// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_response.dart';

/// Result data returned by listFeaturesetVersionFeatures.
class const ListFeaturesetVersionFeaturesResult({
  /// The link to the next page of Feature objects. If null, there are no additional pages.
  final String? nextLink,

  /// An array of objects of type Feature.
  final List<FeatureResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<FeatureResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(value, FeatureResponse.fromMap),
      ),
    );
  }
}
