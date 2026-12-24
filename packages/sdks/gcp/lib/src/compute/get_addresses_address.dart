// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAddressesAddress({
  /// The IP address (for example `1.2.3.4`).
  required final pulumi.Input<String> address,

  /// The IP address type, can be `EXTERNAL` or `INTERNAL`.
  required final pulumi.Input<String> addressType,

  /// The IP address description.
  required final pulumi.Input<String> description,

  /// A map containing IP labels.
  required final pulumi.Input<Map<String, String>> labels,

  /// The IP address name.
  required final pulumi.Input<String> name,

  /// The prefix length of the IP range. If not present, it means the address field is a single IP address.
  required final pulumi.Input<int> prefixLength,

  /// Region that should be considered to search addresses.
  /// All regions are considered if missing.
  required final pulumi.Input<String> region,

  /// The URI of the created resource.
  required final pulumi.Input<String> selfLink,

  /// Indicates if the address is used. Possible values are: RESERVED or IN_USE.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'addressType': addressType,
      'description': description,
      'labels': labels,
      'name': name,
      'prefixLength': prefixLength,
      'region': region,
      'selfLink': selfLink,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      addressType: pulumi.decodeInput(map['addressType'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      prefixLength: pulumi.decodeInput(map['prefixLength'], pulumi.decodeInt),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
