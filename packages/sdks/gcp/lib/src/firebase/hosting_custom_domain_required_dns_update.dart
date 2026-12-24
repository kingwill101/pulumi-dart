// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hosting_custom_domain_required_dns_update_desired.dart';
import 'hosting_custom_domain_required_dns_update_discovered.dart';

class const HostingCustomDomainRequiredDnsUpdate({
  /// (Output)
  /// The last time Hosting checked your CustomDomain's DNS records.
  final pulumi.Input<String?>? checkTime,

  /// A text string to serve at the path.
  final pulumi.Input<List<HostingCustomDomainRequiredDnsUpdateDesired>?>?
  desireds,

  /// Whether Hosting was able to find the required file contents on the
  /// specified path during its last check.
  final pulumi.Input<List<HostingCustomDomainRequiredDnsUpdateDiscovered>?>?
  discovereds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkTime': ?checkTime,
      'desireds':
          ?pulumi.Input.mapOptionalInputValue<
            List<HostingCustomDomainRequiredDnsUpdateDesired>,
            List<Map<String, dynamic>>
          >(
            desireds,
            (value) =>
                pulumi.Input.encodeList<
                  HostingCustomDomainRequiredDnsUpdateDesired,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'discovereds':
          ?pulumi.Input.mapOptionalInputValue<
            List<HostingCustomDomainRequiredDnsUpdateDiscovered>,
            List<Map<String, dynamic>>
          >(
            discovereds,
            (value) =>
                pulumi.Input.encodeList<
                  HostingCustomDomainRequiredDnsUpdateDiscovered,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkTime: pulumi.decodeOptionalInput(
        map['checkTime'],
        pulumi.decodeString,
      ),
      desireds: pulumi.decodeOptionalInput(
        map['desireds'],
        (value) => pulumi.decodeObjectList(
          value,
          HostingCustomDomainRequiredDnsUpdateDesired.fromMap,
        ),
      ),
      discovereds: pulumi.decodeOptionalInput(
        map['discovereds'],
        (value) => pulumi.decodeObjectList(
          value,
          HostingCustomDomainRequiredDnsUpdateDiscovered.fromMap,
        ),
      ),
    );
  }
}
