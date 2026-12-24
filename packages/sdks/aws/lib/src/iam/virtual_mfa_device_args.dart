// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_virtual_mfa_device_virtual_mfa_device_args_doc}
/// The set of arguments for VirtualMfaDevice.
/// {@endtemplate}
/// {@macro pulumi_iam_virtual_mfa_device_virtual_mfa_device_args_doc}
class const VirtualMfaDeviceArgs({
  /// Path for the virtual MFA device.
  final pulumi.Input<String?>? path,

  /// Map of resource tags for the virtual MFA device. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Name of the virtual MFA device. Use with path to uniquely identify a virtual MFA device.
  required final pulumi.Input<String> virtualMfaDeviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path': ?path,
      'tags': ?tags,
      'virtualMfaDeviceName': virtualMfaDeviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualMfaDeviceName: pulumi.decodeInput(
        map['virtualMfaDeviceName'],
        pulumi.decodeString,
      ),
    );
  }
}
