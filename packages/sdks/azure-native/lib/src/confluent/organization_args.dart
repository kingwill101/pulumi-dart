// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'link_organization.dart';
import 'offer_detail.dart';
import 'user_detail.dart';

/// {@template pulumi_confluent_organization_args_doc}
/// The set of arguments for Organization.
/// {@endtemplate}
/// {@macro pulumi_confluent_organization_args_doc}
class const OrganizationArgs({
  /// Link an existing Confluent organization
  final pulumi.Input<LinkOrganization?>? linkOrganization,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Confluent offer detail
  required final pulumi.Input<OfferDetail> offerDetail,

  /// Organization resource name
  final pulumi.Input<String?>? organizationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Subscriber detail
  required final pulumi.Input<UserDetail> userDetail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkOrganization':
          ?pulumi.Input.mapOptionalInputValue<
            LinkOrganization,
            Map<String, dynamic>
          >(linkOrganization, (value) => value.toMap()),
      'location': ?location,
      'offerDetail':
          pulumi.Input.mapInputValue<OfferDetail, Map<String, dynamic>>(
            offerDetail,
            (value) => value.toMap(),
          ),
      'organizationName': ?organizationName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'userDetail':
          pulumi.Input.mapInputValue<UserDetail, Map<String, dynamic>>(
            userDetail,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkOrganization: pulumi.decodeOptionalObjectInput(
        map['linkOrganization'],
        LinkOrganization.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      offerDetail: pulumi.decodeObjectInput(
        map['offerDetail'],
        OfferDetail.fromMap,
      ),
      organizationName: pulumi.decodeOptionalInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userDetail: pulumi.decodeObjectInput(
        map['userDetail'],
        UserDetail.fromMap,
      ),
    );
  }
}
