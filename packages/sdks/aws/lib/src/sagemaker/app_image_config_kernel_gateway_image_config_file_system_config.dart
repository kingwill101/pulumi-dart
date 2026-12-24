// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppImageConfigKernelGatewayImageConfigFileSystemConfig({
  /// The default POSIX group ID (GID). If not specified, defaults to `100`. Valid values are `0` and `100`.
  final pulumi.Input<int?>? defaultGid,

  /// The default POSIX user ID (UID). If not specified, defaults to `1000`. Valid values are `0` and `1000`.
  final pulumi.Input<int?>? defaultUid,

  /// The path within the image to mount the user's EFS home directory. The directory should be empty. If not specified, defaults to `/home/sagemaker-user`.
  ///
  /// &gt; **Note:** When specifying `defaultGid` and `defaultUid`, Valid value pairs are [`0`, `0`] and [`100`, `1000`].
  final pulumi.Input<String?>? mountPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultGid': ?defaultGid,
      'defaultUid': ?defaultUid,
      'mountPath': ?mountPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultGid: pulumi.decodeOptionalInput(
        map['defaultGid'],
        pulumi.decodeInt,
      ),
      defaultUid: pulumi.decodeOptionalInput(
        map['defaultUid'],
        pulumi.decodeInt,
      ),
      mountPath: pulumi.decodeOptionalInput(
        map['mountPath'],
        pulumi.decodeString,
      ),
    );
  }
}
