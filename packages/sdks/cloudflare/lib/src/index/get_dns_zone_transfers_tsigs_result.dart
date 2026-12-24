// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDnsZoneTransfersTsigsResult({
  /// TSIG algorithm.
  required final pulumi.Input<String> algo,
  required final pulumi.Input<String> id,

  /// TSIG key name.
  required final pulumi.Input<String> name,

  /// TSIG secret.
  required final pulumi.Input<String> secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algo': algo,
      'id': id,
      'name': name,
      'secret': secret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algo: pulumi.decodeInput(map['algo'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeString),
    );
  }
}
