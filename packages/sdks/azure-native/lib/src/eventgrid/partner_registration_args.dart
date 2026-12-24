// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_partner_registration_args_doc}
/// The set of arguments for PartnerRegistration.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_partner_registration_args_doc}
class const PartnerRegistrationArgs({
  /// Location of the resource.
  final pulumi.Input<String?>? location,

  /// The immutableId of the corresponding partner registration.
  /// Note: This property is marked for deprecation and is not supported in any future GA API version
  final pulumi.Input<String?>? partnerRegistrationImmutableId,

  /// Name of the partner registration.
  final pulumi.Input<String?>? partnerRegistrationName,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// Tags of the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'partnerRegistrationImmutableId': ?partnerRegistrationImmutableId,
      'partnerRegistrationName': ?partnerRegistrationName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      partnerRegistrationImmutableId: pulumi.decodeOptionalInput(
        map['partnerRegistrationImmutableId'],
        pulumi.decodeString,
      ),
      partnerRegistrationName: pulumi.decodeOptionalInput(
        map['partnerRegistrationName'],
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
    );
  }
}
