// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An individual contact associated with this domain
class const EnrichmentDomainWhoisContactResponse({
  /// The city for this contact
  final pulumi.Input<String?>? city,

  /// The country for this contact
  final pulumi.Input<String?>? country,

  /// The email address for this contact
  final pulumi.Input<String?>? email,

  /// The fax number for this contact
  final pulumi.Input<String?>? fax,

  /// The name of this contact
  final pulumi.Input<String?>? name,

  /// The organization for this contact
  final pulumi.Input<String?>? org,

  /// The phone number for this contact
  final pulumi.Input<String?>? phone,

  /// The postal code for this contact
  final pulumi.Input<String?>? postal,

  /// The state for this contact
  final pulumi.Input<String?>? state,

  /// A list describing the street address for this contact
  final pulumi.Input<List<String>?>? street,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'city': ?city,
      'country': ?country,
      'email': ?email,
      'fax': ?fax,
      'name': ?name,
      'org': ?org,
      'phone': ?phone,
      'postal': ?postal,
      'state': ?state,
      'street': ?street,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      city: pulumi.decodeOptionalInput(map['city'], pulumi.decodeString),
      country: pulumi.decodeOptionalInput(map['country'], pulumi.decodeString),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      fax: pulumi.decodeOptionalInput(map['fax'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      org: pulumi.decodeOptionalInput(map['org'], pulumi.decodeString),
      phone: pulumi.decodeOptionalInput(map['phone'], pulumi.decodeString),
      postal: pulumi.decodeOptionalInput(map['postal'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      street: pulumi.decodeOptionalInput(
        map['street'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
