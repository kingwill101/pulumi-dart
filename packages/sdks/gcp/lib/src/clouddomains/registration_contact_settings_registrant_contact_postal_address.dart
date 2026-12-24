// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistrationContactSettingsRegistrantContactPostalAddress({
  /// Unstructured address lines describing the lower levels of an address.
  /// Because values in addressLines do not have type information and may sometimes contain multiple values in a single
  /// field (e.g. "Austin, TX"), it is important that the line order is clear. The order of address lines should be
  /// "envelope order" for the country/region of the address. In places where this can vary (e.g. Japan), addressLanguage
  /// is used to make it explicit (e.g. "ja" for large-to-small ordering and "ja-Latn" or "en" for small-to-large). This way,
  /// the most specific line of an address can be selected based on the language.
  final pulumi.Input<List<String>?>? addressLines,

  /// Highest administrative subdivision which is used for postal addresses of a country or region. For example, this can be a state,
  /// a province, an oblast, or a prefecture. Specifically, for Spain this is the province and not the autonomous community
  /// (e.g. "Barcelona" and not "Catalonia"). Many countries don't use an administrative area in postal addresses. E.g. in Switzerland
  /// this should be left unpopulated.
  final pulumi.Input<String?>? administrativeArea,

  /// Generally refers to the city/town portion of the address. Examples: US city, IT comune, UK post town. In regions of the world
  /// where localities are not well defined or do not fit into this structure well, leave locality empty and use addressLines.
  final pulumi.Input<String?>? locality,

  /// The name of the organization at the address.
  final pulumi.Input<String?>? organization,

  /// Postal code of the address. Not all countries use or require postal codes to be present, but where they are used,
  /// they may trigger additional validation with other parts of the address (e.g. state/zip validation in the U.S.A.).
  final pulumi.Input<String?>? postalCode,

  /// The recipient at the address. This field may, under certain circumstances, contain multiline information. For example,
  /// it might contain "care of" information.
  final pulumi.Input<List<String>?>? recipients,

  /// Required. CLDR region code of the country/region of the address. This is never inferred and it is up to the user to
  /// ensure the value is correct. See https://cldr.unicode.org/ and
  /// https://www.unicode.org/cldr/charts/30/supplemental/territory_information.html for details. Example: "CH" for Switzerland.
  required final pulumi.Input<String> regionCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressLines': ?addressLines,
      'administrativeArea': ?administrativeArea,
      'locality': ?locality,
      'organization': ?organization,
      'postalCode': ?postalCode,
      'recipients': ?recipients,
      'regionCode': regionCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressLines: pulumi.decodeOptionalInput(
        map['addressLines'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      administrativeArea: pulumi.decodeOptionalInput(
        map['administrativeArea'],
        pulumi.decodeString,
      ),
      locality: pulumi.decodeOptionalInput(
        map['locality'],
        pulumi.decodeString,
      ),
      organization: pulumi.decodeOptionalInput(
        map['organization'],
        pulumi.decodeString,
      ),
      postalCode: pulumi.decodeOptionalInput(
        map['postalCode'],
        pulumi.decodeString,
      ),
      recipients: pulumi.decodeOptionalInput(
        map['recipients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      regionCode: pulumi.decodeInput(map['regionCode'], pulumi.decodeString),
    );
  }
}
