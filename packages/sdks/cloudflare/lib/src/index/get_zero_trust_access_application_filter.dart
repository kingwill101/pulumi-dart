// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationFilter({
  /// The aud of the app.
  final pulumi.Input<String?>? aud,

  /// The domain of the app.
  final pulumi.Input<String?>? domain,

  /// True for only exact string matches against passed name/domain query parameters.
  final pulumi.Input<bool?>? exact,

  /// The name of the app.
  final pulumi.Input<String?>? name,

  /// Search for apps by other listed query parameters.
  final pulumi.Input<String?>? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aud': ?aud,
      'domain': ?domain,
      'exact': ?exact,
      'name': ?name,
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aud: pulumi.decodeOptionalInput(map['aud'], pulumi.decodeString),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      exact: pulumi.decodeOptionalInput(map['exact'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
    );
  }
}
