// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_email_security_domains_get_email_security_domains_args_doc}
/// Arguments for getEmailSecurityDomains.
/// {@endtemplate}
/// {@macro pulumi_index_get_email_security_domains_get_email_security_domains_args_doc}
class const GetEmailSecurityDomainsArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Currently active delivery mode to filter by.
  /// Available values: "DIRECT", "BCC", "JOURNAL", "API", "RETRO_SCAN".
  final pulumi.Input<String?>? activeDeliveryMode,

  /// Delivery mode to filter by.
  /// Available values: "DIRECT", "BCC", "JOURNAL", "API", "RETRO_SCAN".
  final pulumi.Input<String?>? allowedDeliveryMode,

  /// The sorting direction.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Domain names to filter by.
  final pulumi.Input<List<String>?>? domains,

  /// Integration ID to filter by.
  final pulumi.Input<String?>? integrationId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Field to sort by.
  /// Available values: "domain", "createdAt".
  final pulumi.Input<String?>? order,

  /// Search term for filtering records. Behavior may change.
  final pulumi.Input<String?>? search,

  /// Filters response to domains with the provided status.
  /// Available values: "PENDING", "ACTIVE", "FAILED", "TIMEOUT".
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'activeDeliveryMode': ?activeDeliveryMode,
      'allowedDeliveryMode': ?allowedDeliveryMode,
      'direction': ?direction,
      'domains': ?domains,
      'integrationId': ?integrationId,
      'maxItems': ?maxItems,
      'order': ?order,
      'search': ?search,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      activeDeliveryMode: pulumi.decodeOptionalInput(
        map['activeDeliveryMode'],
        pulumi.decodeString,
      ),
      allowedDeliveryMode: pulumi.decodeOptionalInput(
        map['allowedDeliveryMode'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      domains: pulumi.decodeOptionalInput(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      integrationId: pulumi.decodeOptionalInput(
        map['integrationId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
