// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_random_uuid7_random_uuid7_args_doc}
/// The set of arguments for RandomUuid7.
/// {@endtemplate}
/// {@macro pulumi_index_random_uuid7_random_uuid7_args_doc}
class const RandomUuid7Args({
  /// Arbitrary map of values that, when changed, will trigger recreation of resource. See the main provider documentation for more information.
  final pulumi.Input<Map<String, String>?>? keepers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keepers': ?keepers};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keepers: pulumi.decodeOptionalInput(
        map['keepers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
