// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ecr_registry_image_args_doc}
/// The set of arguments for RegistryImage.
/// {@endtemplate}
/// {@macro pulumi_ecr_registry_image_args_doc}
class const RegistryImageArgs({
  /// If `true`, the verification of TLS certificates of the server/registry is disabled. Defaults to `false`
  final pulumi.Input<bool?>? insecureSkipVerify,

  /// If true, then the Docker image won't be deleted on destroy operation. If this is false, it will delete the image from the docker registry on destroy operation. Defaults to `false`
  final pulumi.Input<bool?>? keepRemotely,

  /// The URL of the repository (in the form aws_account_id.dkr.ecr.region.amazonaws.com/repositoryName).
  required final pulumi.Input<String> repositoryUrl,

  /// The source image to push to the registry.
  required final pulumi.Input<String> sourceImage,

  /// The tag to use for the pushed image. If not provided, it defaults to `latest`.
  final pulumi.Input<String?>? tag,

  /// A map of arbitrary strings that, when changed, will force the `docker.RegistryImage` resource to be replaced. This can be used to repush a local image
  final pulumi.Input<Map<String, String>?>? triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'insecureSkipVerify': ?insecureSkipVerify,
      'keepRemotely': ?keepRemotely,
      'repositoryUrl': repositoryUrl,
      'sourceImage': sourceImage,
      'tag': ?tag,
      'triggers': ?triggers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      insecureSkipVerify: pulumi.decodeOptionalInput(
        map['insecureSkipVerify'],
        pulumi.decodeBool,
      ),
      keepRemotely: pulumi.decodeOptionalInput(
        map['keepRemotely'],
        pulumi.decodeBool,
      ),
      repositoryUrl: pulumi.decodeInput(
        map['repositoryUrl'],
        pulumi.decodeString,
      ),
      sourceImage: pulumi.decodeInput(map['sourceImage'], pulumi.decodeString),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
      triggers: pulumi.decodeOptionalInput(
        map['triggers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
