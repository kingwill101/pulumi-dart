// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EdgeCacheOriginOriginRedirect({
  /// The set of redirect response codes that the CDN
  /// follows. Values of
  /// [RedirectConditions](https://cloud.google.com/media-cdn/docs/reference/rest/v1/projects.locations.edgeCacheOrigins#redirectconditions)
  /// are accepted.
  final pulumi.Input<List<String>?>? redirectConditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'redirectConditions': ?redirectConditions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      redirectConditions: pulumi.decodeOptionalInput(
        map['redirectConditions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
