// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ServiceEmailDomainAssociation resources.
class const ServiceEmailDomainAssociationState({
  /// The ID of the Communication Service. Changing this forces a new communication service email domain association to be created.
  final pulumi.Input<String?>? communicationServiceId,

  /// The ID of the EMail Service Domain. Changing this forces a new communication service email domain association to be created.
  final pulumi.Input<String?>? emailServiceDomainId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communicationServiceId': ?communicationServiceId,
      'emailServiceDomainId': ?emailServiceDomainId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communicationServiceId: pulumi.decodeOptionalInput(
        map['communicationServiceId'],
        pulumi.decodeString,
      ),
      emailServiceDomainId: pulumi.decodeOptionalInput(
        map['emailServiceDomainId'],
        pulumi.decodeString,
      ),
    );
  }
}
