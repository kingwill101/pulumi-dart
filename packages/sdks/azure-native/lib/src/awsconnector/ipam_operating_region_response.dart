// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of IpamOperatingRegion
class const IpamOperatingRegionResponse({
  /// &lt;p&gt;The name of the operating Region.&lt;/p&gt;
  final pulumi.Input<String?>? regionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'regionName': ?regionName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regionName: pulumi.decodeOptionalInput(
        map['regionName'],
        pulumi.decodeString,
      ),
    );
  }
}
