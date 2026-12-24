// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpn_site_o365_policy_traffic_category.dart';

class const VpnSiteO365Policy({
  /// A `trafficCategory` block as defined above.
  final pulumi.Input<VpnSiteO365PolicyTrafficCategory?>? trafficCategory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'trafficCategory':
          ?pulumi.Input.mapOptionalInputValue<
            VpnSiteO365PolicyTrafficCategory,
            Map<String, dynamic>
          >(trafficCategory, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      trafficCategory: pulumi.decodeOptionalObjectInput(
        map['trafficCategory'],
        VpnSiteO365PolicyTrafficCategory.fromMap,
      ),
    );
  }
}
