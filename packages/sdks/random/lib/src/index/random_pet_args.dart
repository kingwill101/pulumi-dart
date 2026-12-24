// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_random_pet_random_pet_args_doc}
/// The set of arguments for RandomPet.
/// {@endtemplate}
/// {@macro pulumi_index_random_pet_random_pet_args_doc}
class const RandomPetArgs({
  /// Arbitrary map of values that, when changed, will trigger recreation of resource. See the main provider documentation for more information.
  final pulumi.Input<Map<String, String>?>? keepers,

  /// The length (in words) of the pet name. Defaults to 2
  final pulumi.Input<int?>? length,

  /// A string to prefix the name with.
  final pulumi.Input<String?>? prefix,

  /// The character to separate words in the pet name. Defaults to "-"
  final pulumi.Input<String?>? separator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keepers': ?keepers,
      'length': ?length,
      'prefix': ?prefix,
      'separator': ?separator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keepers: pulumi.decodeOptionalInput(
        map['keepers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      length: pulumi.decodeOptionalInput(map['length'], pulumi.decodeInt),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      separator: pulumi.decodeOptionalInput(
        map['separator'],
        pulumi.decodeString,
      ),
    );
  }
}
