// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EdgeCacheOriginFlexShielding({
  /// Whenever possible, content will be fetched from origin and cached in or
  /// near the specified origin. Best effort.
  /// You must specify exactly one FlexShieldingRegion. Possible values include
  /// `AFRICA_SOUTH1`, `ME_CENTRAL1`, `EUROPE_WEST3`, and `US_EAST5`. See
  /// [FlexShieldingRegion](https://cloud.google.com/media-cdn/docs/reference/rest/v1/projects.locations.edgeCacheOrigins#FlexShieldingRegion)
  /// for the full list of supported regions.
  final pulumi.Input<String?>? flexShieldingRegions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'flexShieldingRegions': ?flexShieldingRegions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flexShieldingRegions: pulumi.decodeOptionalInput(
        map['flexShieldingRegions'],
        pulumi.decodeString,
      ),
    );
  }
}
