// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pod_dnsconfig_option_patch.dart';

/// PodDNSConfig defines the DNS parameters of a pod in addition to those generated from DNSPolicy.
class const PodDNSConfigPatch({
  /// A list of DNS name server IP addresses. This will be appended to the base nameservers generated from DNSPolicy. Duplicated nameservers will be removed.
  final pulumi.Input<List<String>?>? nameservers,

  /// A list of DNS resolver options. This will be merged with the base options generated from DNSPolicy. Duplicated entries will be removed. Resolution options given in Options will override those that appear in the base DNSPolicy.
  final pulumi.Input<List<PodDNSConfigOptionPatch>?>? options,

  /// A list of DNS search domains for host-name lookup. This will be appended to the base search paths generated from DNSPolicy. Duplicated search paths will be removed.
  final pulumi.Input<List<String>?>? searches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nameservers': ?nameservers,
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            List<PodDNSConfigOptionPatch>,
            List<Map<String, dynamic>>
          >(
            options,
            (value) =>
                pulumi.Input.encodeList<
                  PodDNSConfigOptionPatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'searches': ?searches,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nameservers: pulumi.decodeOptionalInput(
        map['nameservers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      options: pulumi.decodeOptionalInput(
        map['options'],
        (value) =>
            pulumi.decodeObjectList(value, PodDNSConfigOptionPatch.fromMap),
      ),
      searches: pulumi.decodeOptionalInput(
        map['searches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
