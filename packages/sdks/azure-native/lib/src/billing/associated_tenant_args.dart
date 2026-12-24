// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'associated_tenant_properties.dart';

/// {@template pulumi_billing_associated_tenant_args_doc}
/// The set of arguments for AssociatedTenant.
/// {@endtemplate}
/// {@macro pulumi_billing_associated_tenant_args_doc}
class const AssociatedTenantArgs({
  /// The ID that uniquely identifies a tenant.
  final pulumi.Input<String?>? associatedTenantName,

  /// The ID that uniquely identifies a billing account.
  required final pulumi.Input<String> billingAccountName,

  /// An associated tenant.
  final pulumi.Input<AssociatedTenantProperties?>? properties,

  /// Dictionary of metadata associated with the resource. It may not be populated for all resource types. Maximum key/value length supported of 256 characters. Keys/value should not empty value nor null. Keys can not contain &lt; &gt; % & \ ? /
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedTenantName': ?associatedTenantName,
      'billingAccountName': billingAccountName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            AssociatedTenantProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedTenantName: pulumi.decodeOptionalInput(
        map['associatedTenantName'],
        pulumi.decodeString,
      ),
      billingAccountName: pulumi.decodeInput(
        map['billingAccountName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        AssociatedTenantProperties.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
