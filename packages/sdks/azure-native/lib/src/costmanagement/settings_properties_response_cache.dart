// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SettingsPropertiesResponseCache({
  /// Indicates the account type. Allowed values include: EA, PAYG, Modern, Internal, Unknown.
  required final pulumi.Input<String> channel,

  /// Resource ID used by Resource Manager to uniquely identify the scope.
  required final pulumi.Input<String> id,

  /// Display name for the scope.
  required final pulumi.Input<String> name,

  /// Resource ID of the parent scope. For instance, subscription's resource ID for a resource group or a management group resource ID for a subscription.
  final pulumi.Input<String?>? parent,

  /// Indicates the status of the scope. Status only applies to subscriptions and billing accounts.
  final pulumi.Input<String?>? status,

  /// Indicates the type of modern account. Allowed values include: Individual, Enterprise, Partner, Indirect, NotApplicable
  required final pulumi.Input<String> subchannel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channel': channel,
      'id': id,
      'name': name,
      'parent': ?parent,
      'status': ?status,
      'subchannel': subchannel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channel: pulumi.decodeInput(map['channel'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      subchannel: pulumi.decodeInput(map['subchannel'], pulumi.decodeString),
    );
  }
}
