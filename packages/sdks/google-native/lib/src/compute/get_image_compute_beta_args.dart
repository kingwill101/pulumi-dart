// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_beta_get_image_compute_beta_args_doc}
/// Arguments for getImage.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_get_image_compute_beta_args_doc}
class const GetImageComputeBetaArgs({
  required final pulumi.Input<String> image,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'image': image, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
