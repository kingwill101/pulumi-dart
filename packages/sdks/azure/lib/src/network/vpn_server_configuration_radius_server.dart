// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpnServerConfigurationRadiusServer({
  /// The Address of the Radius Server.
  required final pulumi.Input<String> address,

  /// The Score of the Radius Server determines the priority of the server. Ranges from 1 to 30.
  required final pulumi.Input<int> score,

  /// The Secret used to communicate with the Radius Server.
  required final pulumi.Input<String> secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'score': score,
      'secret': secret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      score: pulumi.decodeInput(map['score'], pulumi.decodeInt),
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeString),
    );
  }
}
