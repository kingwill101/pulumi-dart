// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceNetworkVpcAssociationDnsOptions({
  /// Preference for which private domains have a private hosted zone created for and associated with the specified VPC. Only supported when `privateDnsEnabled` is `true`. Valid Values are `VERIFIED_DOMAINS_ONLY`, `ALL_DOMAINS`, `VERIFIED_DOMAINS_AND_SPECIFIED_DOMAINS` and `SPECIFIED_DOMAINS_ONLY`.
  final pulumi.Input<String?>? privateDnsPreference,

  /// Private domains to create private hosted zones for and associate with the specified VPC. Only supported when `privateDnsEnabled` is `true` and `privateDnsPreference` is `VERIFIED_DOMAINS_AND_SPECIFIED_DOMAINS` or `SPECIFIED_DOMAINS_ONLY`.
  final pulumi.Input<List<String>?>? privateDnsSpecifiedDomains,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateDnsPreference': ?privateDnsPreference,
      'privateDnsSpecifiedDomains': ?privateDnsSpecifiedDomains,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateDnsPreference: pulumi.decodeOptionalInput(
        map['privateDnsPreference'],
        pulumi.decodeString,
      ),
      privateDnsSpecifiedDomains: pulumi.decodeOptionalInput(
        map['privateDnsSpecifiedDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
