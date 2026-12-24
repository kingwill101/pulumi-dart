// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_profile_response.dart';

class SubscriptionFeatureRegistrationResponseProperties {
  /// The feature approval type.
  final pulumi.Input<String> approvalType;

  /// Authorization Profile
  final pulumi.Input<AuthorizationProfileResponse?>? authorizationProfile;

  /// The feature description.
  final pulumi.Input<String?>? description;

  /// The featureDisplayName.
  final pulumi.Input<String> displayName;

  /// The feature documentation link.
  final pulumi.Input<String> documentationLink;

  /// The featureName.
  final pulumi.Input<String> featureName;

  /// Key-value pairs for meta data.
  final pulumi.Input<Map<String, String>?>? metadata;

  /// The providerNamespace.
  final pulumi.Input<String> providerNamespace;

  /// The feature registration date.
  final pulumi.Input<String> registrationDate;

  /// The feature release date.
  final pulumi.Input<String> releaseDate;

  /// Indicates whether feature should be displayed in Portal.
  final pulumi.Input<bool?>? shouldFeatureDisplayInPortal;

  /// The state.
  final pulumi.Input<String?>? state;

  /// The subscriptionId.
  final pulumi.Input<String> subscriptionId;

  /// The tenantId.
  final pulumi.Input<String> tenantId;

  /// Creates a new [SubscriptionFeatureRegistrationResponseProperties].
  /// [approvalType] The feature approval type.
  /// [authorizationProfile] Authorization Profile
  /// [description] The feature description.
  /// [displayName] The featureDisplayName.
  /// [documentationLink] The feature documentation link.
  /// [featureName] The featureName.
  /// [metadata] Key-value pairs for meta data.
  /// [providerNamespace] The providerNamespace.
  /// [registrationDate] The feature registration date.
  /// [releaseDate] The feature release date.
  /// [shouldFeatureDisplayInPortal] Indicates whether feature should be displayed in Portal.
  /// [state] The state.
  /// [subscriptionId] The subscriptionId.
  /// [tenantId] The tenantId.
  new({
    required this.approvalType,
    this.authorizationProfile,
    this.description,
    required this.displayName,
    required this.documentationLink,
    required this.featureName,
    this.metadata,
    required this.providerNamespace,
    required this.registrationDate,
    required this.releaseDate,
    pulumi.Input<bool?>? shouldFeatureDisplayInPortal,
    this.state,
    required this.subscriptionId,
    required this.tenantId,
  }) : shouldFeatureDisplayInPortal =
           shouldFeatureDisplayInPortal ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalType': approvalType,
      'authorizationProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorizationProfileResponse,
            Map<String, dynamic>
          >(authorizationProfile, (value) => value.toMap()),
      'description': ?description,
      'displayName': displayName,
      'documentationLink': documentationLink,
      'featureName': featureName,
      'metadata': ?metadata,
      'providerNamespace': providerNamespace,
      'registrationDate': registrationDate,
      'releaseDate': releaseDate,
      'shouldFeatureDisplayInPortal': ?shouldFeatureDisplayInPortal,
      'state': ?state,
      'subscriptionId': subscriptionId,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalType: pulumi.decodeInput(
        map['approvalType'],
        pulumi.decodeString,
      ),
      authorizationProfile: pulumi.decodeOptionalObjectInput(
        map['authorizationProfile'],
        AuthorizationProfileResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      documentationLink: pulumi.decodeInput(
        map['documentationLink'],
        pulumi.decodeString,
      ),
      featureName: pulumi.decodeInput(map['featureName'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      providerNamespace: pulumi.decodeInput(
        map['providerNamespace'],
        pulumi.decodeString,
      ),
      registrationDate: pulumi.decodeInput(
        map['registrationDate'],
        pulumi.decodeString,
      ),
      releaseDate: pulumi.decodeInput(map['releaseDate'], pulumi.decodeString),
      shouldFeatureDisplayInPortal: pulumi.decodeOptionalInput(
        map['shouldFeatureDisplayInPortal'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
