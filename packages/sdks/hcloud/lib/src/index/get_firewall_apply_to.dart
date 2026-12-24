// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFirewallApplyTo({
  /// (string) Label Selector to select servers the firewall is applied to. Empty if a server is directly
  /// referenced
  required final pulumi.Input<String> labelSelector,

  /// (int) ID of a server where the firewall is applied to. `0` if applied to a label_selector
  required final pulumi.Input<int> server,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labelSelector': labelSelector, 'server': server};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelSelector: pulumi.decodeInput(
        map['labelSelector'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeInput(map['server'], pulumi.decodeInt),
    );
  }
}
