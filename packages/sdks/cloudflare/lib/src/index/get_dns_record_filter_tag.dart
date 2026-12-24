// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDnsRecordFilterTag({
  /// Name of a tag which must *not* be present on the DNS record. Tag filters are case-insensitive.
  final pulumi.Input<String?>? absent,

  /// A tag and value, of the form `&lt;tag-name&gt;:&lt;tag-value&gt;`. The API will only return DNS records that have a tag named `&lt;tag-name&gt;` whose value contains `&lt;tag-value&gt;`. Tag filters are case-insensitive.
  final pulumi.Input<String?>? contains,

  /// A tag and value, of the form `&lt;tag-name&gt;:&lt;tag-value&gt;`. The API will only return DNS records that have a tag named `&lt;tag-name&gt;` whose value ends with `&lt;tag-value&gt;`. Tag filters are case-insensitive.
  final pulumi.Input<String?>? endswith,

  /// A tag and value, of the form `&lt;tag-name&gt;:&lt;tag-value&gt;`. The API will only return DNS records that have a tag named `&lt;tag-name&gt;` whose value is `&lt;tag-value&gt;`. Tag filters are case-insensitive.
  final pulumi.Input<String?>? exact,

  /// Name of a tag which must be present on the DNS record. Tag filters are case-insensitive.
  final pulumi.Input<String?>? present,

  /// A tag and value, of the form `&lt;tag-name&gt;:&lt;tag-value&gt;`. The API will only return DNS records that have a tag named `&lt;tag-name&gt;` whose value starts with `&lt;tag-value&gt;`. Tag filters are case-insensitive.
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
