// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallApplyTo({
  /// Label Selector to select servers the firewall should be applied to (only one
  /// of `server` and `labelSelector`can be applied in one block)
  final pulumi.Input<String?>? labelSelector,

  /// ID of the server you want to apply the firewall to (only one of `server`
  /// and `labelSelector`can be applied in one block)
  final pulumi.Input<int?>? server,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labelSelector': ?labelSelector,
      'server': ?server,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelSelector: pulumi.decodeOptionalInput(
        map['labelSelector'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeOptionalInput(map['server'], pulumi.decodeInt),
    );
  }
}
