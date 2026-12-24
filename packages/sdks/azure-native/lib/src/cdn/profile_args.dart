// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity.dart';
import 'profile_log_scrubbing.dart';
import 'sku.dart';

/// {@template pulumi_cdn_profile_args_doc}
/// The set of arguments for Profile.
/// {@endtemplate}
/// {@macro pulumi_cdn_profile_args_doc}
class const ProfileArgs({
  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Defines rules that scrub sensitive fields in the Azure Front Door profile logs.
  final pulumi.Input<ProfileLogScrubbing?>? logScrubbing,

  /// Send and receive timeout on forwarding request to the origin. When timeout is reached, the request fails and returns.
  final pulumi.Input<int?>? originResponseTimeoutSeconds,

  /// Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  final pulumi.Input<String?>? profileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The pricing tier (defines Azure Front Door Standard or Premium or a CDN provider, feature list and rate) of the profile.
  required final pulumi.Input<Sku> sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'logScrubbing':
          ?pulumi.Input.mapOptionalInputValue<
            ProfileLogScrubbing,
            Map<String, dynamic>
          >(logScrubbing, (value) => value.toMap()),
      'originResponseTimeoutSeconds': ?originResponseTimeoutSeconds,
      'profileName': ?profileName,
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logScrubbing: pulumi.decodeOptionalObjectInput(
        map['logScrubbing'],
        ProfileLogScrubbing.fromMap,
      ),
      originResponseTimeoutSeconds: pulumi.decodeOptionalInput(
        map['originResponseTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      profileName: pulumi.decodeOptionalInput(
        map['profileName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
