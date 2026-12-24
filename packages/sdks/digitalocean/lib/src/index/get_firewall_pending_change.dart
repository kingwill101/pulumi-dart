// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFirewallPendingChange({
  final pulumi.Input<int?>? dropletId,
  final pulumi.Input<bool?>? removing,

  /// A status string indicating the current state of the Firewall.
  /// This can be "waiting", "succeeded", or "failed".
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropletId': ?dropletId,
      'removing': ?removing,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropletId: pulumi.decodeOptionalInput(map['dropletId'], pulumi.decodeInt),
      removing: pulumi.decodeOptionalInput(map['removing'], pulumi.decodeBool),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
