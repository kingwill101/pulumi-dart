// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsInforNexus({
  /// Access Key portion of the credentials.
  required final pulumi.Input<String> accessKeyId,

  /// Encryption keys used to encrypt data.
  required final pulumi.Input<String> datakey,

  /// Secret key used to sign requests.
  required final pulumi.Input<String> secretAccessKey,

  /// Identifier for the user.
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': accessKeyId,
      'datakey': datakey,
      'secretAccessKey': secretAccessKey,
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyId: pulumi.decodeInput(map['accessKeyId'], pulumi.decodeString),
      datakey: pulumi.decodeInput(map['datakey'], pulumi.decodeString),
      secretAccessKey: pulumi.decodeInput(
        map['secretAccessKey'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
