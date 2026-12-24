// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_random_bytes_random_bytes_args_doc}
/// The set of arguments for RandomBytes.
/// {@endtemplate}
/// {@macro pulumi_index_random_bytes_random_bytes_args_doc}
class const RandomBytesArgs({
  /// Arbitrary map of values that, when changed, will trigger recreation of resource. See the main provider documentation for more information.
  final pulumi.Input<Map<String, String>?>? keepers,

  /// The number of bytes requested. The minimum value for length is 1.
  required final pulumi.Input<int> length,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keepers': ?keepers, 'length': length};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keepers: pulumi.decodeOptionalInput(
        map['keepers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      length: pulumi.decodeInput(map['length'], pulumi.decodeInt),
    );
  }
}
