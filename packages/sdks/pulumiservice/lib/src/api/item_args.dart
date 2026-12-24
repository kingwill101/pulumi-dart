// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_services_item_args_doc}
/// The set of arguments for Item.
/// {@endtemplate}
/// {@macro pulumi_api_services_item_args_doc}
class const ItemArgs({
  /// List of items
  required final pulumi.Input<List<dynamic>> items,

  /// Maximum number of items to return on the first page (max 1000)
  final pulumi.Input<int?>? maxResults,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The owner name
  required final pulumi.Input<String> ownerName,

  /// The owner type
  required final pulumi.Input<String> ownerType,

  /// The service name
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items': items,
      'maxResults': ?maxResults,
      'orgName': orgName,
      'ownerName': ownerName,
      'ownerType': ownerType,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeInput(
        map['items'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      maxResults: pulumi.decodeOptionalInput(
        map['maxResults'],
        pulumi.decodeInt,
      ),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      ownerName: pulumi.decodeInput(map['ownerName'], pulumi.decodeString),
      ownerType: pulumi.decodeInput(map['ownerType'], pulumi.decodeString),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
