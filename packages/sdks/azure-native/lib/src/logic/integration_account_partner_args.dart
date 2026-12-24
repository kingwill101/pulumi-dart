// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partner_content.dart';

/// {@template pulumi_logic_integration_account_partner_args_doc}
/// The set of arguments for IntegrationAccountPartner.
/// {@endtemplate}
/// {@macro pulumi_logic_integration_account_partner_args_doc}
class const IntegrationAccountPartnerArgs({
  /// The partner content.
  required final pulumi.Input<PartnerContent> content,

  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The metadata.
  final pulumi.Input<dynamic>? metadata,

  /// The integration account partner name.
  final pulumi.Input<String?>? partnerName,

  /// The partner type.
  required final pulumi.Input<dynamic> partnerType,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content':
          pulumi.Input.mapInputValue<PartnerContent, Map<String, dynamic>>(
            content,
            (value) => value.toMap(),
          ),
      'integrationAccountName': integrationAccountName,
      'location': ?location,
      'metadata': ?metadata,
      'partnerName': ?partnerName,
      'partnerType': partnerType,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeObjectInput(map['content'], PartnerContent.fromMap),
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      partnerName: pulumi.decodeOptionalInput(
        map['partnerName'],
        pulumi.decodeString,
      ),
      partnerType: pulumi.decodeInput(map['partnerType'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
