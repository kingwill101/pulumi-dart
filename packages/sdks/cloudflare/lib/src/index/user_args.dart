// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_user_user_args_doc}
/// The set of arguments for User.
/// {@endtemplate}
/// {@macro pulumi_index_user_user_args_doc}
class const UserArgs({
  /// The country in which the user lives.
  final pulumi.Input<String?>? country,

  /// User's first name
  final pulumi.Input<String?>? firstName,

  /// User's last name
  final pulumi.Input<String?>? lastName,

  /// User's telephone number
  final pulumi.Input<String?>? telephone,

  /// The zipcode or postal code where the user lives.
  final pulumi.Input<String?>? zipcode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'country': ?country,
      'firstName': ?firstName,
      'lastName': ?lastName,
      'telephone': ?telephone,
      'zipcode': ?zipcode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      country: pulumi.decodeOptionalInput(map['country'], pulumi.decodeString),
      firstName: pulumi.decodeOptionalInput(
        map['firstName'],
        pulumi.decodeString,
      ),
      lastName: pulumi.decodeOptionalInput(
        map['lastName'],
        pulumi.decodeString,
      ),
      telephone: pulumi.decodeOptionalInput(
        map['telephone'],
        pulumi.decodeString,
      ),
      zipcode: pulumi.decodeOptionalInput(map['zipcode'], pulumi.decodeString),
    );
  }
}
