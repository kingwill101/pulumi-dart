// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEmailSecurityDomainFilter({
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
      'activeDeliveryMode': ?activeDeliveryMode,
      'allowedDeliveryMode': ?allowedDeliveryMode,
      'direction': ?direction,
      'domains': ?domains,
      'integrationId': ?integrationId,
      'order': ?order,
      'search': ?search,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
