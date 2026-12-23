// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'partner_attachment_bgp.dart';

/// {@template pulumi_index_partner_attachment_partner_attachment_args_doc}
/// The set of arguments for PartnerAttachment.
/// {@endtemplate}
/// {@macro pulumi_index_partner_attachment_partner_attachment_args_doc}
class PartnerAttachmentArgs {
  final pulumi.Input<PartnerAttachmentBgp?>? bgp;
  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The authentication key for the BGP session as a write-only argument that is never stored in state. Requires Terraform 1.11 or later.
  final pulumi.Input<String?>? bgpAuthKeyWo;
  /// The connection bandwidth in Mbps
  final pulumi.Input<int> connectionBandwidthInMbps;
  /// The NaaS provider
  final pulumi.Input<String> naasProvider;
  /// The name of the Partner Attachment
  final pulumi.Input<String?>? name;
  /// The UUID of the Parent Partner Attachment
  final pulumi.Input<String?>? parentUuid;
  /// The redundancy zone for the NaaS
  final pulumi.Input<String?>? redundancyZone;
  /// The region where the Partner Attachment will be created
  final pulumi.Input<String> region;
  /// The list of VPC IDs to attach the Partner Attachment to
  final pulumi.Input<List<String>> vpcIds;

  /// Creates a new [PartnerAttachmentArgs].
  /// [bgp] Optional.
  /// [bgpAuthKeyWo] **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// [connectionBandwidthInMbps] The connection bandwidth in Mbps
  /// [naasProvider] The NaaS provider
  /// [name] The name of the Partner Attachment
  /// [parentUuid] The UUID of the Parent Partner Attachment
  /// [redundancyZone] The redundancy zone for the NaaS
  /// [region] The region where the Partner Attachment will be created
  /// [vpcIds] The list of VPC IDs to attach the Partner Attachment to
  const PartnerAttachmentArgs({
    this.bgp,
    this.bgpAuthKeyWo,
    required this.connectionBandwidthInMbps,
    required this.naasProvider,
    this.name,
    this.parentUuid,
    this.redundancyZone,
    required this.region,
    required this.vpcIds,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgp': ?pulumi.Input.mapOptionalInputValue<PartnerAttachmentBgp, Map<String, dynamic>>(bgp, (value) => value.toMap()),
      'bgpAuthKeyWo': ?bgpAuthKeyWo,
      'connectionBandwidthInMbps': connectionBandwidthInMbps,
      'naasProvider': naasProvider,
      'name': ?name,
      'parentUuid': ?parentUuid,
      'redundancyZone': ?redundancyZone,
      'region': region,
      'vpcIds': vpcIds,
    };
  }

  factory PartnerAttachmentArgs.fromMap(Map<String, dynamic> map) {
    return PartnerAttachmentArgs(
      bgp: (() { final guardedValue = map['bgp']; if (guardedValue == null) return null; return pulumi.Input.fromValue(PartnerAttachmentBgp.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      bgpAuthKeyWo: (() { final guardedValue = map['bgpAuthKeyWo']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      connectionBandwidthInMbps: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['connectionBandwidthInMbps'])),
      naasProvider: pulumi.Input.fromValue(map['naasProvider'] as String),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      parentUuid: (() { final guardedValue = map['parentUuid']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      redundancyZone: (() { final guardedValue = map['redundancyZone']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: pulumi.Input.fromValue(map['region'] as String),
      vpcIds: pulumi.Input.fromValue((map['vpcIds'] as List).cast<String>()),
    );
  }
}
