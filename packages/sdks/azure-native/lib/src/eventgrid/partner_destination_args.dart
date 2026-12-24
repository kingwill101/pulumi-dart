// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_partner_destination_args_doc}
/// The set of arguments for PartnerDestination.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_partner_destination_args_doc}
class const PartnerDestinationArgs({
  /// Activation state of the partner destination.
  final pulumi.Input<dynamic>? activationState,

  /// Endpoint Base URL of the partner destination
  final pulumi.Input<String?>? endpointBaseUrl,

  /// Endpoint context associated with this partner destination.
  final pulumi.Input<String?>? endpointServiceContext,

  /// Expiration time of the partner destination. If this timer expires and the partner destination was never activated,
  /// the partner destination and corresponding channel are deleted.
  final pulumi.Input<String?>? expirationTimeIfNotActivatedUtc,

  /// Location of the resource.
  final pulumi.Input<String?>? location,

  /// Context or helpful message that can be used during the approval process.
  final pulumi.Input<String?>? messageForActivation,

  /// Name of the partner destination.
  final pulumi.Input<String?>? partnerDestinationName,

  /// The immutable Id of the corresponding partner registration.
  final pulumi.Input<String?>? partnerRegistrationImmutableId,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// Tags of the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationState': ?activationState,
      'endpointBaseUrl': ?endpointBaseUrl,
      'endpointServiceContext': ?endpointServiceContext,
      'expirationTimeIfNotActivatedUtc': ?expirationTimeIfNotActivatedUtc,
      'location': ?location,
      'messageForActivation': ?messageForActivation,
      'partnerDestinationName': ?partnerDestinationName,
      'partnerRegistrationImmutableId': ?partnerRegistrationImmutableId,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationState: pulumi.decodeOptionalInput(
        map['activationState'],
        (value) => value,
      ),
      endpointBaseUrl: pulumi.decodeOptionalInput(
        map['endpointBaseUrl'],
        pulumi.decodeString,
      ),
      endpointServiceContext: pulumi.decodeOptionalInput(
        map['endpointServiceContext'],
        pulumi.decodeString,
      ),
      expirationTimeIfNotActivatedUtc: pulumi.decodeOptionalInput(
        map['expirationTimeIfNotActivatedUtc'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      messageForActivation: pulumi.decodeOptionalInput(
        map['messageForActivation'],
        pulumi.decodeString,
      ),
      partnerDestinationName: pulumi.decodeOptionalInput(
        map['partnerDestinationName'],
        pulumi.decodeString,
      ),
      partnerRegistrationImmutableId: pulumi.decodeOptionalInput(
        map['partnerRegistrationImmutableId'],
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
