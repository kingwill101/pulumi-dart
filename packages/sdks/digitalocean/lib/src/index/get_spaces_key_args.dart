// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_spaces_key_get_spaces_key_args_doc}
/// Arguments for getSpacesKey.
/// {@endtemplate}
/// {@macro pulumi_index_get_spaces_key_get_spaces_key_args_doc}
class const GetSpacesKeyArgs({
  /// The Access Key ID of the Spaces key.
  required final pulumi.Input<String> accessKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accessKey': accessKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKey: pulumi.decodeInput(map['accessKey'], pulumi.decodeString),
    );
  }
}
