// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lightsail_disk_attachment_disk_attachment_args_doc}
/// The set of arguments for DiskAttachment.
/// {@endtemplate}
/// {@macro pulumi_lightsail_disk_attachment_disk_attachment_args_doc}
class const DiskAttachmentArgs({
  /// Name of the Lightsail disk.
  required final pulumi.Input<String> diskName,

  /// Disk path to expose to the instance.
  required final pulumi.Input<String> diskPath,

  /// Name of the Lightsail instance to attach to.
  required final pulumi.Input<String> instanceName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskName': diskName,
      'diskPath': diskPath,
      'instanceName': instanceName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskName: pulumi.decodeInput(map['diskName'], pulumi.decodeString),
      diskPath: pulumi.decodeInput(map['diskPath'], pulumi.decodeString),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
