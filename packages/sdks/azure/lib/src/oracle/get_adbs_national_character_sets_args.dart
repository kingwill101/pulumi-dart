// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oracle_get_adbs_national_character_sets_get_adbs_national_character_sets_args_doc}
/// Arguments for getAdbsNationalCharacterSets.
/// {@endtemplate}
/// {@macro pulumi_oracle_get_adbs_national_character_sets_get_adbs_national_character_sets_args_doc}
class const GetAdbsNationalCharacterSetsArgs({
  /// The Azure Region to query for the national character sets in.
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': location};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
