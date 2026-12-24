// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerPoolSetMatchTopology({
  /// A list of ISO 3166-1 alpha-2 country codes. Matches when the request's country is in this list.
  final pulumi.Input<List<String>?>? countries,

  /// A list of Cloudflare PoP codes. Matches when the request's PoP is in this list.
  final pulumi.Input<List<String>?>? pops,

  /// A list of Cloudflare region codes (e.g. `WNAM`, `ENAM`, `WEU`). Matches when the request's region is in this list.
  final pulumi.Input<List<String>?>? regions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'countries': ?countries,
      'pops': ?pops,
      'regions': ?regions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      countries: pulumi.decodeOptionalInput(
        map['countries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pops: pulumi.decodeOptionalInput(
        map['pops'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
