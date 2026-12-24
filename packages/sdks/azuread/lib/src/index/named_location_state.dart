// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'named_location_country.dart';
import 'named_location_ip.dart';

/// Input properties used for looking up and filtering NamedLocation resources.
class const NamedLocationState({
  /// A `country` block as documented below, which configures a country-based named location.
  final pulumi.Input<NamedLocationCountry?>? country,

  /// The friendly name for this named location.
  final pulumi.Input<String?>? displayName,

  /// An `ip` block as documented below, which configures an IP-based named location.
  ///
  /// &gt; Exactly one of `ip` or `country` must be specified. Changing between these forces a new resource to be created.
  final pulumi.Input<NamedLocationIp?>? ip,

  /// The object ID of the named location.
  final pulumi.Input<String?>? objectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'country':
          ?pulumi.Input.mapOptionalInputValue<
            NamedLocationCountry,
            Map<String, dynamic>
          >(country, (value) => value.toMap()),
      'displayName': ?displayName,
      'ip':
          ?pulumi.Input.mapOptionalInputValue<
            NamedLocationIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
      'objectId': ?objectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      country: pulumi.decodeOptionalObjectInput(
        map['country'],
        NamedLocationCountry.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      ip: pulumi.decodeOptionalObjectInput(map['ip'], NamedLocationIp.fromMap),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
    );
  }
}
