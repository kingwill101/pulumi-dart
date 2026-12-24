// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// {@template pulumi_network_security_partner_provider_args_doc}
/// The set of arguments for SecurityPartnerProvider.
/// {@endtemplate}
/// {@macro pulumi_network_security_partner_provider_args_doc}
class const SecurityPartnerProviderArgs({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Security Partner Provider.
  final pulumi.Input<String?>? securityPartnerProviderName,

  /// The security provider name.
  final pulumi.Input<dynamic>? securityProviderName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The virtualHub to which the Security Partner Provider belongs.
  final pulumi.Input<SubResource?>? virtualHub,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'securityPartnerProviderName': ?securityPartnerProviderName,
      'securityProviderName': ?securityProviderName,
      'tags': ?tags,
      'virtualHub':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(virtualHub, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityPartnerProviderName: pulumi.decodeOptionalInput(
        map['securityPartnerProviderName'],
        pulumi.decodeString,
      ),
      securityProviderName: pulumi.decodeOptionalInput(
        map['securityProviderName'],
        (value) => value,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualHub: pulumi.decodeOptionalObjectInput(
        map['virtualHub'],
        SubResource.fromMap,
      ),
    );
  }
}
