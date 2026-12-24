// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedSslCertificateManaged({
  /// Domains for which a managed SSL certificate will be valid.  Currently,
  /// there can be up to 100 domains in this list.
  required final pulumi.Input<List<String>> domains,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domains': domains};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domains: pulumi.decodeInput(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
