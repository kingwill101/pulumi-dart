// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_cloudinit_disk_cloudinit_disk_args_doc}
/// The set of arguments for CloudinitDisk.
/// {@endtemplate}
/// {@macro pulumi_index_cloudinit_disk_cloudinit_disk_args_doc}
class const CloudinitDiskArgs({
  /// Cloud-init meta-data content (usually YAML)
  required final pulumi.Input<String> metaData,

  /// Name for this cloud-init disk resource
  final pulumi.Input<String?>? name,

  /// Cloud-init network configuration (optional, usually YAML)
  final pulumi.Input<String?>? networkConfig,

  /// Cloud-init user-data content (usually YAML)
  required final pulumi.Input<String> userData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metaData': metaData,
      'name': ?name,
      'networkConfig': ?networkConfig,
      'userData': userData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metaData: pulumi.decodeInput(map['metaData'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeOptionalInput(
        map['networkConfig'],
        pulumi.decodeString,
      ),
      userData: pulumi.decodeInput(map['userData'], pulumi.decodeString),
    );
  }
}
