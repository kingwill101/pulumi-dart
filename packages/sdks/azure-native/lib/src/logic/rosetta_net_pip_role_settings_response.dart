// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rosetta_net_pip_business_document_response.dart';

/// The integration account RosettaNet ProcessConfiguration role settings.
class const RosettaNetPipRoleSettingsResponse({
  /// The action name.
  required final pulumi.Input<String> action,

  /// The RosettaNet ProcessConfiguration business document.
  required final pulumi.Input<RosettaNetPipBusinessDocumentResponse>
  businessDocument,

  /// The description.
  final pulumi.Input<String?>? description,

  /// The role name.
  required final pulumi.Input<String> role,

  /// The RosettaNet ProcessConfiguration role type.
  required final pulumi.Input<String> roleType,

  /// The service name.
  required final pulumi.Input<String> service,

  /// The service classification name.
  required final pulumi.Input<String> serviceClassification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'businessDocument':
          pulumi.Input.mapInputValue<
            RosettaNetPipBusinessDocumentResponse,
            Map<String, dynamic>
          >(businessDocument, (value) => value.toMap()),
      'description': ?description,
      'role': role,
      'roleType': roleType,
      'service': service,
      'serviceClassification': serviceClassification,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      businessDocument: pulumi.decodeObjectInput(
        map['businessDocument'],
        RosettaNetPipBusinessDocumentResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      roleType: pulumi.decodeInput(map['roleType'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
      serviceClassification: pulumi.decodeInput(
        map['serviceClassification'],
        pulumi.decodeString,
      ),
    );
  }
}
