// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'put_alias_request_additional_properties.dart';

/// Put subscription properties.
class const PutAliasRequestProperties({
  /// Put alias request additional properties.
  final pulumi.Input<PutAliasRequestAdditionalProperties?>?
  additionalProperties,

  /// Billing scope of the subscription.
  /// For CustomerLed and FieldLed - /billingAccounts/{billingAccountName}/billingProfiles/{billingProfileName}/invoiceSections/{invoiceSectionName}
  /// For PartnerLed - /billingAccounts/{billingAccountName}/customers/{customerName}
  /// For Legacy EA - /billingAccounts/{billingAccountName}/enrollmentAccounts/{enrollmentAccountName}
  final pulumi.Input<String?>? billingScope,

  /// The friendly name of the subscription.
  final pulumi.Input<String?>? displayName,

  /// Reseller Id
  final pulumi.Input<String?>? resellerId,

  /// This parameter can be used to create alias for existing subscription Id
  final pulumi.Input<String?>? subscriptionId,

  /// The workload type of the subscription. It can be either Production or DevTest.
  final pulumi.Input<dynamic>? workload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties':
          ?pulumi.Input.mapOptionalInputValue<
            PutAliasRequestAdditionalProperties,
            Map<String, dynamic>
          >(additionalProperties, (value) => value.toMap()),
      'billingScope': ?billingScope,
      'displayName': ?displayName,
      'resellerId': ?resellerId,
      'subscriptionId': ?subscriptionId,
      'workload': ?workload,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalProperties: pulumi.decodeOptionalObjectInput(
        map['additionalProperties'],
        PutAliasRequestAdditionalProperties.fromMap,
      ),
      billingScope: pulumi.decodeOptionalInput(
        map['billingScope'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      resellerId: pulumi.decodeOptionalInput(
        map['resellerId'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      workload: pulumi.decodeOptionalInput(map['workload'], (value) => value),
    );
  }
}
