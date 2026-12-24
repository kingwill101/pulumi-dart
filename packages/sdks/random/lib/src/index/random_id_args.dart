// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_random_id_random_id_args_doc}
/// The set of arguments for RandomId.
/// {@endtemplate}
/// {@macro pulumi_index_random_id_random_id_args_doc}
class const RandomIdArgs({
  /// The number of random bytes to produce. The minimum value is 1, which produces eight bits of randomness.
  required final pulumi.Input<int> byteLength,

  /// Arbitrary map of values that, when changed, will trigger recreation of resource. See the main provider documentation for more information.
  final pulumi.Input<Map<String, String>?>? keepers,

  /// Arbitrary string to prefix the output value with. This string is supplied as-is, meaning it is not guaranteed to be URL-safe or base64 encoded.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'byteLength': byteLength,
      'keepers': ?keepers,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      byteLength: pulumi.decodeInput(map['byteLength'], pulumi.decodeInt),
      keepers: pulumi.decodeOptionalInput(
        map['keepers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}
