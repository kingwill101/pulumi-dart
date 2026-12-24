// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_resource_args_doc}
/// The set of arguments for Resource.
/// {@endtemplate}
/// {@macro pulumi_index_resource_args_doc}
class const ResourceArgs({
  required final pulumi.Input<String> bytes,
  required final pulumi.Input<String> expectBase64,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bytes': bytes,
      'expectBase64': expectBase64,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bytes: pulumi.decodeInput(map['bytes'], pulumi.decodeString),
      expectBase64: pulumi.decodeInput(map['expectBase64'], pulumi.decodeString),
    );
  }
}
