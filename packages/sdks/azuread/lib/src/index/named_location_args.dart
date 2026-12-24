// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'named_location_country.dart';
import 'named_location_ip.dart';

/// {@template pulumi_index_named_location_named_location_args_doc}
/// The set of arguments for NamedLocation.
/// {@endtemplate}
/// {@macro pulumi_index_named_location_named_location_args_doc}
class const NamedLocationArgs({
  /// A `country` block as documented below, which configures a country-based named location.
  final pulumi.Input<NamedLocationCountry?>? country,

  /// The friendly name for this named location.
  required final pulumi.Input<String> displayName,

  /// An `ip` block as documented below, which configures an IP-based named location.
  ///
  /// &gt; Exactly one of `ip` or `country` must be specified. Changing between these forces a new resource to be created.
  final pulumi.Input<NamedLocationIp?>? ip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'country':
          ?pulumi.Input.mapOptionalInputValue<
            NamedLocationCountry,
            Map<String, dynamic>
          >(country, (value) => value.toMap()),
      'displayName': displayName,
      'ip':
          ?pulumi.Input.mapOptionalInputValue<
            NamedLocationIp,
            Map<String, dynamic>
          >(ip, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      country: pulumi.decodeOptionalObjectInput(
        map['country'],
        NamedLocationCountry.fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      ip: pulumi.decodeOptionalObjectInput(map['ip'], NamedLocationIp.fromMap),
    );
  }
}
