// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_random_shuffle_random_shuffle_args_doc}
/// The set of arguments for RandomShuffle.
/// {@endtemplate}
/// {@macro pulumi_index_random_shuffle_random_shuffle_args_doc}
class const RandomShuffleArgs({
  /// The list of strings to shuffle.
  required final pulumi.Input<List<String>> inputs,

  /// Arbitrary map of values that, when changed, will trigger recreation of resource. See the main provider documentation for more information.
  final pulumi.Input<Map<String, String>?>? keepers,

  /// The number of results to return. Defaults to the number of items in the `input` list. If fewer items are requested, some elements will be excluded from the result. If more items are requested, items will be repeated in the result but not more frequently than the number of items in the input list.
  final pulumi.Input<int?>? resultCount,

  /// Arbitrary string with which to seed the random number generator, in order to produce less-volatile permutations of the list.
  final pulumi.Input<String?>? seed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputs': inputs,
      'keepers': ?keepers,
      'resultCount': ?resultCount,
      'seed': ?seed,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputs: pulumi.decodeInput(
        map['inputs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keepers: pulumi.decodeOptionalInput(
        map['keepers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resultCount: pulumi.decodeOptionalInput(
        map['resultCount'],
        pulumi.decodeInt,
      ),
      seed: pulumi.decodeOptionalInput(map['seed'], pulumi.decodeString),
    );
  }
}
