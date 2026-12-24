// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppIngressIpSecurityRestriction({
  /// The IP-filter action.
  required final pulumi.Input<String> action,

  /// Description of the IP restriction rule that is being sent to the container-app.
  required final pulumi.Input<String> description,

  /// CIDR notation that matches the incoming IP address.
  required final pulumi.Input<String> ipAddressRange,

  /// The name of the Container App.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'description': description,
      'ipAddressRange': ipAddressRange,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      ipAddressRange: pulumi.decodeInput(
        map['ipAddressRange'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
