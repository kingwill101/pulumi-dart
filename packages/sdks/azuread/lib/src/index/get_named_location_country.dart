// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNamedLocationCountry({
  required final pulumi.Input<List<String>> countriesAndRegions,
  required final pulumi.Input<String> countryLookupMethod,
  required final pulumi.Input<bool> includeUnknownCountriesAndRegions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'countriesAndRegions': countriesAndRegions,
      'countryLookupMethod': countryLookupMethod,
      'includeUnknownCountriesAndRegions': includeUnknownCountriesAndRegions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      countriesAndRegions: pulumi.decodeInput(
        map['countriesAndRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      countryLookupMethod: pulumi.decodeInput(
        map['countryLookupMethod'],
        pulumi.decodeString,
      ),
      includeUnknownCountriesAndRegions: pulumi.decodeInput(
        map['includeUnknownCountriesAndRegions'],
        pulumi.decodeBool,
      ),
    );
  }
}
