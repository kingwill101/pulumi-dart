// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDnsRecordFilterComment({
  /// If this parameter is present, only records *without* a comment are returned.
  final pulumi.Input<String?>? absent,

  /// Substring of the DNS record comment. Comment filters are case-insensitive.
  final pulumi.Input<String?>? contains,

  /// Suffix of the DNS record comment. Comment filters are case-insensitive.
  final pulumi.Input<String?>? endswith,

  /// Exact value of the DNS record comment. Comment filters are case-insensitive.
  final pulumi.Input<String?>? exact,

  /// If this parameter is present, only records *with* a comment are returned.
  final pulumi.Input<String?>? present,

  /// Prefix of the DNS record comment. Comment filters are case-insensitive.
  final pulumi.Input<String?>? startswith,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'absent': ?absent,
      'contains': ?contains,
      'endswith': ?endswith,
      'exact': ?exact,
      'present': ?present,
      'startswith': ?startswith,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      absent: pulumi.decodeOptionalInput(map['absent'], pulumi.decodeString),
      contains: pulumi.decodeOptionalInput(
        map['contains'],
        pulumi.decodeString,
      ),
      endswith: pulumi.decodeOptionalInput(
        map['endswith'],
        pulumi.decodeString,
      ),
      exact: pulumi.decodeOptionalInput(map['exact'], pulumi.decodeString),
      present: pulumi.decodeOptionalInput(map['present'], pulumi.decodeString),
      startswith: pulumi.decodeOptionalInput(
        map['startswith'],
        pulumi.decodeString,
      ),
    );
  }
}
