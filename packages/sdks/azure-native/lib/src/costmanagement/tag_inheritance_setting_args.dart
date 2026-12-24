// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_inheritance_properties.dart';

/// {@template pulumi_costmanagement_tag_inheritance_setting_args_doc}
/// The set of arguments for TagInheritanceSetting.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_tag_inheritance_setting_args_doc}
class const TagInheritanceSettingArgs({
  /// Specifies the kind of settings.
  /// Expected value is 'taginheritance'.
  required final pulumi.Input<String> kind,

  /// The properties of the tag inheritance setting.
  final pulumi.Input<TagInheritanceProperties?>? properties,

  /// The scope associated with this setting. This includes 'subscriptions/{subscriptionId}' for subscription scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}' for Billing Account scope, 'providers/Microsoft.Billing/billingAccounts/{billingAccountId}/billingProfiles/{billingProfileId}' for billing profile scope.
  required final pulumi.Input<String> scope,

  /// Setting type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            TagInheritanceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'scope': scope,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        TagInheritanceProperties.fromMap,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
