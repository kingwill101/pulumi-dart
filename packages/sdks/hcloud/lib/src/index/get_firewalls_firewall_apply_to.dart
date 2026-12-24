// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFirewallsFirewallApplyTo({
  required final pulumi.Input<String> labelSelector,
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
