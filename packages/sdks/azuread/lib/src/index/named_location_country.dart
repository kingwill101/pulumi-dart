// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NamedLocationCountry({
  /// List of countries and/or regions in two-letter format specified by ISO 3166-2.
  required final pulumi.Input<List<String>> countriesAndRegions,

  /// Method of detecting country the user is located in. Possible values are `clientIpAddress` for IP-based location and `authenticatorAppGps` for Authenticator app GPS-based location.  Defaults to `clientIpAddress`.
  final pulumi.Input<String?>? countryLookupMethod,

  /// Whether IP addresses that don't map to a country or region should be included in the named location. Defaults to `false`.
  final pulumi.Input<bool?>? includeUnknownCountriesAndRegions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'countriesAndRegions': countriesAndRegions,
      'countryLookupMethod': ?countryLookupMethod,
      'includeUnknownCountriesAndRegions': ?includeUnknownCountriesAndRegions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      countriesAndRegions: pulumi.decodeInput(
        map['countriesAndRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      countryLookupMethod: pulumi.decodeOptionalInput(
        map['countryLookupMethod'],
        pulumi.decodeString,
      ),
      includeUnknownCountriesAndRegions: pulumi.decodeOptionalInput(
        map['includeUnknownCountriesAndRegions'],
        pulumi.decodeBool,
      ),
    );
  }
}
