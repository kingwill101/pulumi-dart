// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CacheDns({
  /// The DNS search domain for the HPC Cache.
  final pulumi.Input<String?>? searchDomain,

  /// A list of DNS servers for the HPC Cache. At most three IP(s) are allowed to set.
  required final pulumi.Input<List<String>> servers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'searchDomain': ?searchDomain, 'servers': servers};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      searchDomain: pulumi.decodeOptionalInput(
        map['searchDomain'],
        pulumi.decodeString,
      ),
      servers: pulumi.decodeInput(
        map['servers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
