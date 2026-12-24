// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_resource_args_doc}
/// The set of arguments for Resource.
/// {@endtemplate}
/// {@macro pulumi_index_resource_args_doc}
class const ResourceArgs({
  required final pulumi.Input<int> count,
  required final pulumi.Input<bool> flag,
  required final pulumi.Input<String> kind,
  required final pulumi.Input<double> ratio,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'flag': flag,
      'kind': kind,
      'ratio': ratio,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      flag: pulumi.decodeInput(map['flag'], pulumi.decodeBool),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      ratio: pulumi.decodeInput(map['ratio'], pulumi.decodeNumber),
    );
  }
}
