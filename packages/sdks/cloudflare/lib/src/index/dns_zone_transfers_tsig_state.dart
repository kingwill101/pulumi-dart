// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DnsZoneTransfersTsig resources.
class const DnsZoneTransfersTsigState({
  final pulumi.Input<String?>? accountId,

  /// TSIG algorithm.
  final pulumi.Input<String?>? algo,

  /// TSIG key name.
  final pulumi.Input<String?>? name,

  /// TSIG secret.
  final pulumi.Input<String?>? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'algo': ?algo,
      'name': ?name,
      'secret': ?secret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      algo: pulumi.decodeOptionalInput(map['algo'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
    );
  }
}
