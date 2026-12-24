// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_remote_image_get_remote_image_args_doc}
/// Arguments for getRemoteImage.
/// {@endtemplate}
/// {@macro pulumi_index_get_remote_image_get_remote_image_args_doc}
class const GetRemoteImageArgs({
  /// The name of the Docker image, including any tags or SHA256 repo digests.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
