// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_access_applications_get_zero_trust_access_applications_args_doc}
/// Arguments for getZeroTrustAccessApplications.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_access_applications_get_zero_trust_access_applications_args_doc}
class const GetZeroTrustAccessApplicationsArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// The aud of the app.
  final pulumi.Input<String?>? aud,

  /// The domain of the app.
  final pulumi.Input<String?>? domain,

  /// True for only exact string matches against passed name/domain query parameters.
  final pulumi.Input<bool?>? exact,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// The name of the app.
  final pulumi.Input<String?>? name,

  /// Search for apps by other listed query parameters.
  final pulumi.Input<String?>? search,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'aud': ?aud,
      'domain': ?domain,
      'exact': ?exact,
      'maxItems': ?maxItems,
      'name': ?name,
      'search': ?search,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      aud: pulumi.decodeOptionalInput(map['aud'], pulumi.decodeString),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      exact: pulumi.decodeOptionalInput(map['exact'], pulumi.decodeBool),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
