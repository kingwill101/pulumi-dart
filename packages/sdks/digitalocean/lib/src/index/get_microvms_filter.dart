// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMicrovmsFilter({
  /// Set to `true` to require that a field match all of the
  /// `values` instead of just one or more of them. This is useful when matching
  /// against multi-valued fields such as lists or sets where you want to ensure
  /// that all of the `values` are present in the list or set.
  final pulumi.Input<bool?>? all,

  /// Filter the MicroVMs by this key. This may be one of `id`,
  /// `name`, `region`, `networking`, `httpProtocol`, `currentState`,
  /// `failureReason`, `autoResume`, `ports`, `tags`, `urn`, or `createdAt`.
  required final pulumi.Input<String> key,

  /// One of `exact` (default), `re`, or `substring`. For
  /// string-typed fields, specify `re` to match by using the `values` as regular
  /// expressions, or specify `substring` to match by treating the `values` as
  /// substrings to find within the string field.
  final pulumi.Input<String?>? matchBy,

  /// A list of values to match against the `key` field. Only
  /// retrieves MicroVMs where the `key` field takes on one or more of the values
  /// provided here.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'all': ?all,
      'key': key,
      'matchBy': ?matchBy,
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      all: pulumi.decodeOptionalInput(map['all'], pulumi.decodeBool),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      matchBy: pulumi.decodeOptionalInput(map['matchBy'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
