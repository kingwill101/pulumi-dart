// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkManagerAdminRuleDestination({
  /// Specifies the address prefix.
  required final pulumi.Input<String> addressPrefix,

  /// Specifies the address prefix type. Possible values are `IPPrefix` and `ServiceTag`. For more information, please see [this document](https://learn.microsoft.com/en-us/azure/virtual-network-manager/concept-security-admins#source-and-destination-types).
  required final pulumi.Input<String> addressPrefixType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': addressPrefix,
      'addressPrefixType': addressPrefixType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      addressPrefixType: pulumi.decodeInput(
        map['addressPrefixType'],
        pulumi.decodeString,
      ),
    );
  }
}
