// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_security_connector_application_args_doc}
/// The set of arguments for SecurityConnectorApplication.
/// {@endtemplate}
/// {@macro pulumi_security_security_connector_application_args_doc}
class const SecurityConnectorApplicationArgs({
  /// The security Application key - unique key for the standard application
  final pulumi.Input<String?>? applicationId,

  /// The application conditionSets - see examples
  required final pulumi.Input<List<dynamic>> conditionSets,

  /// description of the application
  final pulumi.Input<String?>? description,

  /// display name of the application
  final pulumi.Input<String?>? displayName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The security connector name.
  required final pulumi.Input<String> securityConnectorName,

  /// The application source, what it affects, e.g. Assessments
  required final pulumi.Input<dynamic> sourceResourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'conditionSets': conditionSets,
      'description': ?description,
      'displayName': ?displayName,
      'resourceGroupName': resourceGroupName,
      'securityConnectorName': securityConnectorName,
      'sourceResourceType': sourceResourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      conditionSets: pulumi.decodeInput(
        map['conditionSets'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityConnectorName: pulumi.decodeInput(
        map['securityConnectorName'],
        pulumi.decodeString,
      ),
      sourceResourceType: pulumi.decodeInput(
        map['sourceResourceType'],
        (value) => value,
      ),
    );
  }
}
