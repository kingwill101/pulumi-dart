// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Credential details of the shares in account.
class const ShareCredentialDetailsResponse({
  /// Password for the share.
  required final pulumi.Input<String> password,

  /// Name of the share.
  required final pulumi.Input<String> shareName,

  /// Type of the share.
  required final pulumi.Input<String> shareType,

  /// Access protocols supported on the device.
  required final pulumi.Input<List<String>> supportedAccessProtocols,

  /// User name for the share.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': password,
      'shareName': shareName,
      'shareType': shareType,
      'supportedAccessProtocols': supportedAccessProtocols,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
      shareType: pulumi.decodeInput(map['shareType'], pulumi.decodeString),
      supportedAccessProtocols: pulumi.decodeInput(
        map['supportedAccessProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
