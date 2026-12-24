// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZoneHold resources.
class const ZoneHoldState({
  final pulumi.Input<bool?>? hold,

  /// If `holdAfter` is provided and future-dated, the hold will be temporarily disabled,
  /// then automatically re-enabled by the system at the time specified
  /// in this RFC3339-formatted timestamp. A past-dated `holdAfter` value will have
  /// no effect on an existing, enabled hold. Providing an empty string will set its value
  /// to the current time. Providing `null` will disable the hold indefinitely.
  final pulumi.Input<String?>? holdAfter,

  /// If `true`, the zone hold will extend to block any subdomain of the given zone, as well
  /// as SSL4SaaS Custom Hostnames. For example, a zone hold on a zone with the hostname
  /// 'example.com' and include_subdomains=true will block 'example.com',
  /// 'staging.example.com', 'api.staging.example.com', etc.
  final pulumi.Input<bool?>? includeSubdomains,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hold': ?hold,
      'holdAfter': ?holdAfter,
      'includeSubdomains': ?includeSubdomains,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hold: pulumi.decodeOptionalInput(map['hold'], pulumi.decodeBool),
      holdAfter: pulumi.decodeOptionalInput(
        map['holdAfter'],
        pulumi.decodeString,
      ),
      includeSubdomains: pulumi.decodeOptionalInput(
        map['includeSubdomains'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
