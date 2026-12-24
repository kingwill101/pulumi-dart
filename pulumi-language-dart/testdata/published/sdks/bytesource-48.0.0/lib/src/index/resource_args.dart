// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_resource_args_doc}
/// The set of arguments for Resource.
/// {@endtemplate}
/// {@macro pulumi_index_resource_args_doc}
class const ResourceArgs({
  required final pulumi.Input<String> base64,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'base64': base64,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      base64: pulumi.decodeInput(map['base64'], pulumi.decodeString),
    );
  }
}
