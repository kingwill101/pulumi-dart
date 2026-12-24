// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDnsRecordFilterContent({
  /// Substring of the DNS record content. Content filters are case-insensitive.
  final pulumi.Input<String?>? contains,

  /// Suffix of the DNS record content. Content filters are case-insensitive.
  final pulumi.Input<String?>? endswith,

  /// Exact value of the DNS record content. Content filters are case-insensitive.
  final pulumi.Input<String?>? exact,

  /// Prefix of the DNS record content. Content filters are case-insensitive.
  final pulumi.Input<String?>? startswith,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contains': ?contains,
      'endswith': ?endswith,
      'exact': ?exact,
      'startswith': ?startswith,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contains: pulumi.decodeOptionalInput(
        map['contains'],
        pulumi.decodeString,
      ),
      endswith: pulumi.decodeOptionalInput(
        map['endswith'],
        pulumi.decodeString,
      ),
      exact: pulumi.decodeOptionalInput(map['exact'], pulumi.decodeString),
      startswith: pulumi.decodeOptionalInput(
        map['startswith'],
        pulumi.decodeString,
      ),
    );
  }
}
