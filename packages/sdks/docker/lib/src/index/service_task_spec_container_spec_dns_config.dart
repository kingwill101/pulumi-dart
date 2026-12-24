// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTaskSpecContainerSpecDnsConfig({
  /// The IP addresses of the name servers
  required final pulumi.Input<List<String>> nameservers,

  /// A list of internal resolver variables to be modified (e.g., `debug`, `ndots:3`, etc.)
  final pulumi.Input<List<String>?>? options,

  /// A search list for host-name lookup
  final pulumi.Input<List<String>?>? searches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nameservers': nameservers,
      'options': ?options,
      'searches': ?searches,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nameservers: pulumi.decodeInput(
        map['nameservers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      options: pulumi.decodeOptionalInput(
        map['options'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      searches: pulumi.decodeOptionalInput(
        map['searches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
