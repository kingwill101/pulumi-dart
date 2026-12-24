// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDedicatedInferencesFilter({
  /// Set to `true` to require that a field match all of the `values` instead of just one.
  final pulumi.Input<bool?>? all,

  /// Filter the dedicated inference endpoints by this key. This may be one of `id`, `name`, `region`, `status`, `vpcUuid`, `publicEndpointFqdn`, `privateEndpointFqdn`, `createdAt`, `updatedAt`.
  required final pulumi.Input<String> key,

  /// One of `exact` (default), `re`, or `substring`. For string-typed fields, the match mode controls how the filter is applied.
  final pulumi.Input<String?>? matchBy,

  /// A list of values to match against the `key` field.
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
