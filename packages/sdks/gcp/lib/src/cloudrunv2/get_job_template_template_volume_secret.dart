// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_template_template_volume_secret_item.dart';

class const GetJobTemplateTemplateVolumeSecret({
  /// Integer representation of mode bits to use on created files by default. Must be a value between 0000 and 0777 (octal), defaulting to 0444. Directories within the path are not affected by this setting.
  required final pulumi.Input<int> defaultMode,

  /// If unspecified, the volume will expose a file whose name is the secret, relative to VolumeMount.mount_path. If specified, the key will be used as the version to fetch from Cloud Secret Manager and the path will be the name of the file exposed in the volume. When items are defined, they must specify a path and a version.
  required final pulumi.Input<List<GetJobTemplateTemplateVolumeSecretItem>>
  items,

  /// The name of the secret in Cloud Secret Manager. Format: {secret} if the secret is in the same project. projects/{project}/secrets/{secret} if the secret is in a different project.
  required final pulumi.Input<String> secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultMode': defaultMode,
      'items':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateVolumeSecretItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateVolumeSecretItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secret': secret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultMode: pulumi.decodeInput(map['defaultMode'], pulumi.decodeInt),
      items: pulumi.decodeInput(
        map['items'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateVolumeSecretItem.fromMap,
        ),
      ),
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeString),
    );
  }
}
