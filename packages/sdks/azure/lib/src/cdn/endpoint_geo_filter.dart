// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointGeoFilter({
  /// The Action of the Geo Filter. Possible values include `Allow` and `Block`.
  required final pulumi.Input<String> action,

  /// A List of two letter country codes (e.g. `US`, `GB`) to be associated with this Geo Filter.
  required final pulumi.Input<List<String>> countryCodes,

  /// The relative path applicable to geo filter.
  required final pulumi.Input<String> relativePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'countryCodes': countryCodes,
      'relativePath': relativePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      countryCodes: pulumi.decodeInput(
        map['countryCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      relativePath: pulumi.decodeInput(
        map['relativePath'],
        pulumi.decodeString,
      ),
    );
  }
}
