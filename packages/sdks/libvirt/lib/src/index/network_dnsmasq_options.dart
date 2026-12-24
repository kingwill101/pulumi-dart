// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_dnsmasq_options_option.dart';

class const NetworkDnsmasqOptions({
  final pulumi.Input<List<NetworkDnsmasqOptionsOption>?>? options,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkDnsmasqOptionsOption>,
            List<Map<String, dynamic>>
          >(
            options,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkDnsmasqOptionsOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      options: pulumi.decodeOptionalInput(
        map['options'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkDnsmasqOptionsOption.fromMap),
      ),
    );
  }
}
