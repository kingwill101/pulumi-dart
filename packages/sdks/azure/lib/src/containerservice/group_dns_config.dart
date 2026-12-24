// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupDnsConfig({
  /// A list of nameservers the containers will search out to resolve requests. Changing this forces a new resource to be created.
  required final pulumi.Input<List<String>> nameservers,

  /// A list of [resolver configuration options](https://man7.org/linux/man-pages/man5/resolv.conf.5.html). Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? options,

  /// A list of search domains that DNS requests will search along. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? searchDomains,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nameservers': nameservers,
      'options': ?options,
      'searchDomains': ?searchDomains,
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
      searchDomains: pulumi.decodeOptionalInput(
        map['searchDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
