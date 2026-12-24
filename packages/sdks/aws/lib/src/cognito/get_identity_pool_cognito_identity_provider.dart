// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetIdentityPoolCognitoIdentityProvider({
  required final pulumi.Input<String> clientId,
  required final pulumi.Input<String> providerName,
  required final pulumi.Input<bool> serverSideTokenCheck,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'providerName': providerName,
      'serverSideTokenCheck': serverSideTokenCheck,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      providerName: pulumi.decodeInput(
        map['providerName'],
        pulumi.decodeString,
      ),
      serverSideTokenCheck: pulumi.decodeInput(
        map['serverSideTokenCheck'],
        pulumi.decodeBool,
      ),
    );
  }
}
